import 'dart:convert';

import 'package:routed_core/routed_core.dart';
import 'package:routed_openapi/routed_openapi.dart';

/// JSON schemas (with examples) describing the taskboard API payloads,
/// used as route metadata for automatic OpenAPI generation.
const taskJsonSchema = <String, Object?>{
  'type': 'object',
  'required': ['\$id', 'title', 'completed', 'userId'],
  'properties': {
    '\$id': {
      'type': 'string',
      'pattern': '^[0-9a-f]{20}\$',
      'example': '00000000000000000001',
    },
    'title': {'type': 'string', 'example': 'Buy milk'},
    'completed': {'type': 'boolean', 'example': false},
    'userId': {
      'type': 'string',
      'pattern': '^[0-9a-f]{20}\$',
      'example': '6b2fbf400a1ffde4c06e',
    },
  },
  'example': {
    '\$id': '00000000000000000001',
    'title': 'Buy milk',
    'completed': false,
    'userId': '6b2fbf400a1ffde4c06e',
  },
};

/// JSON schema for an Appwrite user profile (`/api/me`, session exchange).
const userProfileJsonSchema = <String, Object?>{
  'type': 'object',
  'required': ['id', 'name', 'email'],
  'properties': {
    'id': {
      'type': 'string',
      'pattern': '^[0-9a-f]{20}\$',
      'example': '6b2fbf400a1ffde4c06e',
    },
    'name': {'type': 'string', 'example': 'Ada Lovelace'},
    'email': {
      'type': 'string',
      'format': 'email',
      'example': 'ada@example.com',
    },
  },
  'example': {
    'id': '6b2fbf400a1ffde4c06e',
    'name': 'Ada Lovelace',
    'email': 'ada@example.com',
  },
};

/// JSON schema for error responses (`{"error": "..."}`).
const errorJsonSchema = <String, Object?>{
  'type': 'object',
  'required': ['error'],
  'properties': {
    'error': {'type': 'string', 'example': 'unauthorized'},
  },
};

/// JSON schema for validation failures (Routed `ValidationError`, 422).
const validationErrorJsonSchema = <String, Object?>{
  'type': 'object',
  'required': ['errors', 'code', 'message'],
  'properties': {
    'errors': {
      'type': 'object',
      'additionalProperties': {
        'type': 'array',
        'items': {'type': 'string'},
      },
      'example': {
        'title': ['The title field is required.'],
      },
    },
    'code': {'type': 'integer', 'example': 422},
    'message': {'type': 'string', 'example': 'Validation failed. 1 errors.'},
  },
};

/// The `{id:objectId}` path parameter as documented in the spec.
const taskIdParam = ParamSchema(
  'id',
  location: ParamLocation.path,
  description: 'Task ID (Appwrite object ID, 20 hex characters)',
  required: true,
  example: '00000000000000000001',
  jsonSchema: {'type': 'string', 'pattern': '^[0-9a-f]{20}\$'},
);

/// Handler serving the OpenAPI document generated from the engine's route
/// manifest (route metadata attached in `routes.dart`). Generated once,
/// lazily, on first request.
///
/// The manifest converter only understands `:id`-style paths, so typed
/// `{id:objectId}` segments come out mangled (`{id{objectId}}`, a parameter
/// named `objectId`); [_normalizeSpec] rewrites those to plain OpenAPI
/// `{id}` parameters with their example/pattern restored.
Handler openApiHandler(Engine engine) {
  String? cached;
  return (ctx) {
    cached ??= _normalizeSpec(
      manifestToOpenApi(
        engine.buildRouteManifest(),
        config: const OpenApiConfig(
          title: 'Taskboard API',
          version: '1.0.0',
          description:
              'Appwrite-backed taskboard: exchange an Appwrite JWT for a '
              'session, then manage the signed-in user\'s tasks.',
        ),
      ).toJsonString(pretty: true),
    );
    ctx.response.headers.set('Content-Type', 'application/json; charset=utf-8');
    ctx.response.write(cached!);
    return ctx.response;
  };
}

/// Rewrites converter artifacts of `{id:objectId}` routes in the generated
/// spec JSON: path keys and parameter names become `id` (with the example
/// and pattern from [taskIdParam] restored) and operationIds are cleaned.
String _normalizeSpec(String raw) {
  final decoded = jsonDecode(
    raw
        .replaceAll('{id{objectId}}', '{id}')
        .replaceAll('{id:objectId}', '{id}'),
  ) as Map<String, dynamic>;
  final paths = decoded['paths'] as Map<String, dynamic>;
  for (final pathItem in paths.values) {
    if (pathItem is! Map<String, dynamic>) continue;
    for (final operation in pathItem.values) {
      if (operation is! Map<String, dynamic>) continue;
      final operationId = operation['operationId'];
      if (operationId is String) {
        operation['operationId'] = operationId
            .replaceAll('{id:objectId}', 'Id')
            .replaceAll('{objectId}', 'Id')
            .replaceAll('{id}', 'Id');
      }
      final parameters = operation['parameters'];
      if (parameters is List) {
        for (final parameter in parameters) {
          if (parameter is Map<String, dynamic> &&
              parameter['name'] == 'objectId') {
            parameter['name'] = 'id';
            parameter['example'] = '00000000000000000001';
            parameter['schema'] = {
              'type': 'string',
              'pattern': '^[0-9a-f]{20}\$',
            };
          }
        }
      }
    }
  }
  return jsonEncode(decoded);
}
