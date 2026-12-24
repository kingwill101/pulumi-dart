// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersScriptAssetsConfig({
  /// The public URL path prefix under which assets are served. A null request value resets it to `/`; responses represent the root as `/`. All versions in a gradual deployment must use the same canonical value. To change it, first deploy the version containing the change at 100%.
  final pulumi.Input<String?>? basePath,

  /// The contents of a _headers file (used to attach custom headers on asset responses).
  final pulumi.Input<String?>? headers,

  /// Determines the redirects and rewrites of requests for HTML content.
  /// Available values: "auto-trailing-slash", "force-trailing-slash", "drop-trailing-slash", "none".
  final pulumi.Input<String?>? htmlHandling,

  /// Determines the response when a request does not match a static asset, and there is no Worker script.
  /// Available values: "none", "404-page", "single-page-application".
  final pulumi.Input<String?>? notFoundHandling,

  /// The contents of a _redirects file (used to apply redirects or proxy paths ahead of asset serving).
  final pulumi.Input<String?>? redirects,

  /// When a boolean true, requests will always invoke the Worker script. Otherwise, attempt to serve an asset matching the request, falling back to the Worker script. When a list of strings, contains path rules to control routing to either the Worker or assets. Glob (*) and negative (!) rules are supported. Rules must start with either '/' or '!/'. At least one non-negative rule must be provided, and negative rules have higher precedence than non-negative rules.
  final pulumi.Input<dynamic>? runWorkerFirst,

  /// When true and the incoming request matches an asset, that will be served instead of invoking the Worker script. When false, requests will always invoke the Worker script.
  final pulumi.Input<bool?>? serveDirectly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePath': ?basePath,
      'headers': ?headers,
      'htmlHandling': ?htmlHandling,
      'notFoundHandling': ?notFoundHandling,
      'redirects': ?redirects,
      'runWorkerFirst': ?runWorkerFirst,
      'serveDirectly': ?serveDirectly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePath: pulumi.decodeOptionalInput(
        map['basePath'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(map['headers'], pulumi.decodeString),
      htmlHandling: pulumi.decodeOptionalInput(
        map['htmlHandling'],
        pulumi.decodeString,
      ),
      notFoundHandling: pulumi.decodeOptionalInput(
        map['notFoundHandling'],
        pulumi.decodeString,
      ),
      redirects: pulumi.decodeOptionalInput(
        map['redirects'],
        pulumi.decodeString,
      ),
      runWorkerFirst: pulumi.decodeOptionalInput(
        map['runWorkerFirst'],
        (value) => value,
      ),
      serveDirectly: pulumi.decodeOptionalInput(
        map['serveDirectly'],
        pulumi.decodeBool,
      ),
    );
  }
}
