import 'package:routed_auth/routed_auth.dart';
import 'package:routed_core/routed_core.dart';
import 'package:routed_openapi/routed_openapi.dart';

import 'auth/session_handlers.dart';
import 'handlers/me_handler.dart';
import 'openapi/taskboard_openapi.dart';
import 'tasks/handlers.dart';

/// Registers all taskboard routes on [engine], with OpenAPI metadata
/// (summaries, tags, schemas, examples) attached via routed_openapi's
/// fluent route-builder extensions — the spec at `GET /openapi.json` is
/// generated automatically from this registration.
///
/// Dependencies (task store, verifier) are resolved from Routed's
/// container by the handlers/middleware themselves — nothing is passed
/// in here beyond the guard registry.
///
/// - `GET /health` (public)
/// - `POST /api/session`, `DELETE /api/session` (session exchange/logout;
///   gated by the auth middleware's Bearer resolution, not the guard)
/// - `GET /api/me`, `/api/tasks` CRUD — a route group gated by Routed's
///   `guardMiddleware` running the `authenticated` guard ([guards]).
void registerRoutes(
  Engine engine, {
  required AuthGuardRegistry<EngineContext, Response> guards,
}) {
  const tasks = TaskHandlers();

  engine
    ..get('/health', (ctx) => ctx.json({'status': 'ok'}))
        .summary('Health check')
        .tags(['meta'])
        .responseSchema(
          const ResponseSchema(
            200,
            description: 'Server is up',
            jsonSchema: {
              'type': 'object',
              'required': ['status'],
              'properties': {
                'status': {'type': 'string', 'example': 'ok'},
              },
            },
          ),
        )
    ..get(
      '/openapi.json',
      openApiHandler(engine),
    ).schema(const RouteSchema(hidden: true))
    ..post('/api/session', handleCreateSession)
        .summary('Exchange an Appwrite JWT for a session')
        .description(
          'Verifies the Bearer Appwrite JWT and starts a Routed session; '
          'the session cookie then authenticates later calls.',
        )
        .tags(['auth'])
        .schema(
          const RouteSchema(
            params: [
              ParamSchema(
                'Authorization',
                location: ParamLocation.header,
                description: 'Bearer Appwrite JWT (Account.createJWT)',
                required: true,
                example: 'Bearer <appwrite-jwt>',
              ),
            ],
          ),
        )
        .responseSchema(
          const ResponseSchema(
            201,
            description: 'Session established',
            jsonSchema: userProfileJsonSchema,
          ),
        )
        .responseSchema(
          const ResponseSchema(
            401,
            description: 'Missing or invalid JWT',
            jsonSchema: errorJsonSchema,
          ),
        )
    ..delete('/api/session', handleDestroySession)
        .summary('End the session (logout)')
        .tags(['auth'])
        .responseSchema(const ResponseSchema(204, description: 'Session ended'))
    ..group(
      path: '/api',
      middlewares: [
        guardMiddleware(['authenticated'], registry: guards),
      ],
      builder: (router) {
        router
          ..get('/me', handleMe)
              .summary('Current user')
              .tags(['users'])
              .responseSchema(
                const ResponseSchema(
                  200,
                  description: 'The authenticated user profile',
                  jsonSchema: userProfileJsonSchema,
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  401,
                  description: 'Not authenticated',
                  jsonSchema: errorJsonSchema,
                ),
              )
          ..get('/tasks', tasks.list)
              .summary('List tasks')
              .description('The signed-in user\'s tasks, oldest first.')
              .tags(['tasks'])
              .responseSchema(
                const ResponseSchema(
                  200,
                  description: 'The caller\'s tasks',
                  jsonSchema: {
                    'type': 'object',
                    'required': ['tasks'],
                    'properties': {
                      'tasks': {'type': 'array', 'items': taskJsonSchema},
                    },
                  },
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  401,
                  description: 'Not authenticated',
                  jsonSchema: errorJsonSchema,
                ),
              )
          ..post('/tasks', tasks.create)
              .summary('Create a task')
              .tags(['tasks'])
              .requestSchema(
                const BodySchema(
                  description: 'Task to create',
                  required: true,
                  jsonSchema: {
                    'type': 'object',
                    'required': ['title'],
                    'properties': {
                      'title': {'type': 'string', 'example': 'Buy milk'},
                    },
                    'example': {'title': 'Buy milk'},
                  },
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  201,
                  description: 'Task created',
                  jsonSchema: taskJsonSchema,
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  401,
                  description: 'Not authenticated',
                  jsonSchema: errorJsonSchema,
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  422,
                  description: 'Validation failed',
                  jsonSchema: validationErrorJsonSchema,
                ),
              )
          ..patch('/tasks/{id:objectId}', tasks.update)
              .schema(const RouteSchema(params: [taskIdParam]))
              .summary('Set a task\'s completed flag')
              .tags(['tasks'])
              .requestSchema(
                const BodySchema(
                  description: 'New completed state',
                  required: true,
                  jsonSchema: {
                    'type': 'object',
                    'required': ['completed'],
                    'properties': {
                      'completed': {'type': 'boolean', 'example': true},
                    },
                    'example': {'completed': true},
                  },
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  200,
                  description: 'Task updated',
                  jsonSchema: taskJsonSchema,
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  401,
                  description: 'Not authenticated',
                  jsonSchema: errorJsonSchema,
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  404,
                  description: 'Task not found (or not owned by the caller)',
                  jsonSchema: errorJsonSchema,
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  422,
                  description: 'Validation failed',
                  jsonSchema: validationErrorJsonSchema,
                ),
              )
          ..delete('/tasks/{id:objectId}', tasks.delete)
              .schema(const RouteSchema(params: [taskIdParam]))
              .summary('Delete a task')
              .tags(['tasks'])
              .responseSchema(
                const ResponseSchema(204, description: 'Task deleted'),
              )
              .responseSchema(
                const ResponseSchema(
                  401,
                  description: 'Not authenticated',
                  jsonSchema: errorJsonSchema,
                ),
              )
              .responseSchema(
                const ResponseSchema(
                  404,
                  description: 'Task not found (or not owned by the caller)',
                  jsonSchema: errorJsonSchema,
                ),
              );
      },
    );
}
