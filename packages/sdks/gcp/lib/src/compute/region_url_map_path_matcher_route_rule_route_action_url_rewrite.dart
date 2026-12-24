// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_url_map_path_matcher_route_rule_route_action_url_rewrite_regex_rewrite.dart';

class const RegionUrlMapPathMatcherRouteRuleRouteActionUrlRewrite({
  /// Before forwarding the request to the selected service, the request's host header is replaced with contents of hostRewrite.
  /// The value must be from 1 to 255 characters.
  final pulumi.Input<String?>? hostRewrite,

  /// Before forwarding the request to the selected backend service, the matching portion of the request's path is replaced by pathPrefixRewrite.
  /// The value must be from 1 to 1024 characters.
  final pulumi.Input<String?>? pathPrefixRewrite,

  /// If specified, the pattern rewrites the URL path (based on the :path header) using the HTTP template syntax.
  /// A corresponding pathTemplateMatch must be specified. Any template variables must exist in the pathTemplateMatch field.
  /// * At least one variable must be specified in the pathTemplateMatch field
  /// * You can omit variables from the rewritten URL
  /// * The * and ** operators cannot be matched unless they have a corresponding variable name - e.g. {format=*} or {var=**}.
  /// For example, a pathTemplateMatch of /static/{format=**} could be rewritten as /static/content/{format} to prefix
  /// /content to the URL. Variables can also be re-ordered in a rewrite, so that /{country}/{format}/{suffix=**} can be
  /// rewritten as /content/{format}/{country}/{suffix}.
  /// At least one non-empty routeRules[].matchRules[].path_template_match is required.
  /// Only one of pathPrefixRewrite or pathTemplateRewrite may be specified.
  final pulumi.Input<String?>? pathTemplateRewrite,

  /// The regex rewrite to be applied to the URL. Only one of
  /// pathPrefixRewrite, pathTemplateRewrite, or regexRewrite may be
  /// specified.
  /// Structure is documented below.
  final pulumi.Input<
    RegionUrlMapPathMatcherRouteRuleRouteActionUrlRewriteRegexRewrite?
  >?
  regexRewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostRewrite': ?hostRewrite,
      'pathPrefixRewrite': ?pathPrefixRewrite,
      'pathTemplateRewrite': ?pathTemplateRewrite,
      'regexRewrite':
          ?pulumi.Input.mapOptionalInputValue<
            RegionUrlMapPathMatcherRouteRuleRouteActionUrlRewriteRegexRewrite,
            Map<String, dynamic>
          >(regexRewrite, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostRewrite: pulumi.decodeOptionalInput(
        map['hostRewrite'],
        pulumi.decodeString,
      ),
      pathPrefixRewrite: pulumi.decodeOptionalInput(
        map['pathPrefixRewrite'],
        pulumi.decodeString,
      ),
      pathTemplateRewrite: pulumi.decodeOptionalInput(
        map['pathTemplateRewrite'],
        pulumi.decodeString,
      ),
      regexRewrite: pulumi.decodeOptionalObjectInput(
        map['regexRewrite'],
        RegionUrlMapPathMatcherRouteRuleRouteActionUrlRewriteRegexRewrite
            .fromMap,
      ),
    );
  }
}
