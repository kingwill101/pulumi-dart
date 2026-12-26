import 'package:routed_core/routed_core.dart';

import '../auth/request_context.dart';

/// `GET /api/me`: the authenticated user profile.
Future<Response> handleMe(EngineContext ctx) async =>
    ctx.json(currentUser(ctx).toJson());
