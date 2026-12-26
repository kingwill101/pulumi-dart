import 'package:routed_core/routed_core.dart';

/// Registers this app's custom route-parameter types with Routed's
/// [RoutePatternRegistry].
///
/// Routes declare typed parameters as `{name:type}` (e.g. `{id:objectId}`):
/// the type's pattern constrains matching and its `cast` decodes the
/// matched value, so handlers retrieve an already-cast value via
/// `ctx.mustGetParam<T>('id')` (auto-cast) instead of parsing strings.
class ParamTypesProvider extends ServiceProvider {
  ParamTypesProvider();

  @override
  void register(Container container) {
    requireRoutePatternRegistry(
      container,
    ).registerType('objectId', r'[0-9a-f]{20}', cast: (String? value) => value);
  }
}
