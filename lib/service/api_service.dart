import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:jsonplaceholder/model/albums.dart';
import 'package:jsonplaceholder/model/comments.dart';
import 'package:jsonplaceholder/model/photos.dart';
import 'package:jsonplaceholder/model/posts.dart';
import 'package:jsonplaceholder/model/users.dart';
import 'package:jsonplaceholder/model/todos.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com';

  static Future<List<dynamic>> _fetchList(
    String endpoint,
    String responseKey,
  ) async {
    final response = await http
        .get(
          Uri.parse('$baseUrl/$endpoint'),
          headers: const {'Accept': 'application/json'},
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }

    final decoded = json.decode(response.body);
    if (decoded is List<dynamic>) {
      return decoded;
    }
    if (decoded is Map<String, dynamic>) {
      final data = decoded[responseKey];
      if (data is List<dynamic>) {
        return data;
      }
    }
    throw Exception('Format respons API tidak valid');
  }

  // Endpoint Albums
  static Future<List<Albums>> fetchAlbums() async {
    try {
      final data = await _fetchList('products?limit=100', 'products');
      return data.map((item) {
        final product = item as Map<String, dynamic>;
        final id = product['id'] as int;
        return Albums.fromJson({
          'userId': (id % 10) + 1,
          'id': id,
          'title': product['title'],
        });
      }).toList();
    } on Exception catch (error) {
      throw Exception('Gagal memuat albums ($error)');
    }
  }

  // Endpoint Comments
  static Future<List<Comments>> fetchComments() async {
    try {
      final data = await _fetchList('comments?limit=100', 'comments');
      return data.map((item) {
        final comment = item as Map<String, dynamic>;
        final user = comment['user'] as Map<String, dynamic>? ?? {};
        final username = (user['username'] as String?) ?? 'user';
        final name =
            (user['fullName'] as String?) ??
            (username.isEmpty ? 'User $username' : username);
        return Comments.fromJson({
          'postId': comment['postId'],
          'id': comment['id'],
          'name': name,
          'email': '$username@example.com',
          'body': comment['body'],
        });
      }).toList();
    } on Exception catch (error) {
      throw Exception('Gagal memuat comments ($error)');
    }
  }

  // Endpoint Photos
  static Future<List<Photos>> fetchPhotos() async {
    try {
      final data = await _fetchList('products?limit=100', 'products');
      return data.map((item) {
        final product = item as Map<String, dynamic>;
        final id = product['id'] as int;
        final images = product['images'] as List<dynamic>? ?? const [];
        final thumbnail =
            (product['thumbnail'] as String?) ??
            (images.isNotEmpty ? images.first as String : '');
        return Photos.fromJson({
          'albumId': (id % 10) + 1,
          'id': id,
          'title': product['title'],
          'url': thumbnail,
          'thumbnailUrl': thumbnail,
        });
      }).toList();
    } on Exception catch (error) {
      throw Exception('Gagal memuat photos ($error)');
    }
  }

  // Endpoint Posts
  static Future<List<Posts>> fetchPosts() async {
    try {
      final data = await _fetchList('posts?limit=100', 'posts');
      return data
          .map((json) => Posts.fromJson(json as Map<String, dynamic>))
          .toList();
    } on Exception catch (error) {
      throw Exception('Gagal memuat posts ($error)');
    }
  }

  // Endpoint Users
  static Future<List<Users>> fetchUsers() async {
    try {
      final data = await _fetchList('users?limit=100', 'users');
      return data.map((item) {
        final user = item as Map<String, dynamic>;
        final address = user['address'] as Map<String, dynamic>? ?? {};
        final company = user['company'] as Map<String, dynamic>? ?? {};
        final coordinates =
            address['coordinates'] as Map<String, dynamic>? ?? {};
        return Users.fromJson({
          'id': user['id'],
          'name': '${user['firstName'] ?? ''} ${user['lastName'] ?? ''}'.trim(),
          'username': user['username'],
          'email': user['email'],
          'address': {
            'street': address['address'],
            'suite': address['address'] == null ? '' : 'Unit',
            'city': address['city'],
            'zipcode': address['postalCode'],
            'geo': {
              'lat': coordinates['lat']?.toString() ?? '0',
              'lng': coordinates['lng']?.toString() ?? '0',
            },
          },
          'phone': user['phone'],
          'website': user['domain'],
          'company': {
            'name': company['name'],
            'catchPhrase': company['title'],
            'bs': company['department'],
          },
        });
      }).toList();
    } on Exception catch (error) {
      throw Exception('Gagal memuat users ($error)');
    }
  }

  // Endpoint Todos
  static Future<List<Todos>> fetchTodos() async {
    try {
      final data = await _fetchList('todos?limit=100', 'todos');
      return data
          .map((json) => Todos.fromJson(json as Map<String, dynamic>))
          .toList();
    } on Exception catch (error) {
      throw Exception('Gagal memuat todos ($error)');
    }
  }
}
