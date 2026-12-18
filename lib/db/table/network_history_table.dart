import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:objectbox/objectbox.dart';

/// createTime: 2023/10/20 on 21:29
/// desc:
///
/// @author azhon
@Entity()
class NetworkHistoryTable {
  @Id()
  int id;
  String? method;
  String? url;
  String? reqHeaders;
  String? params;
  int? startTime;
  String? respHeaders;
  String? response;
  int? endTime;
  int? statusCode;
  String? reasonPhrase;
  int? contentLength;

  NetworkHistoryTable({
    this.id = 0,
    this.method,
    this.url,
    this.params,
    this.reqHeaders,
    this.startTime,
    this.respHeaders,
    this.response,
  });

  Map<String, String> transformHeaders(Headers? headers) {
    final Map<String, String> map = {};
    headers?.forEach((name, values) {
      map[name] = values.first;
    });
    return map;
  }

  int get cost => (endTime ?? 0) - (startTime ?? 0);

  String get origin => Uri.parse(url ?? '').origin;

  String get path => Uri.parse(url ?? '').path;

  Map<String, dynamic>? get requestHeaders {
    if (reqHeaders != null && reqHeaders!.isNotEmpty) {
      return jsonDecode(reqHeaders!);
    }
    return null;
  }

  Map<String, dynamic>? get responseHeaders {
    if (respHeaders != null && respHeaders!.isNotEmpty) {
      return jsonDecode(respHeaders!);
    }
    return null;
  }

  String get pathParams {
    final uri = Uri.parse(url ?? '');
    final contact = uri.query.isEmpty ? '' : '?';
    return uri.path + contact + uri.query;
  }
}
