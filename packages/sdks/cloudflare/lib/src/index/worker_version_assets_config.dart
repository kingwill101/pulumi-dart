// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerVersionAssetsConfig({
  /// The public URL path prefix under which assets are served. A null request value resets it to `/`; responses represent the root as `/`. All versions in a gradual deployment must use the same canonical value. To change it, first deploy the version containing the change at 100%.
  final pulumi.Input<String?>? basePath,

  /// Determines the redirects and rewrites of requests for HTML content.
  /// Available values: "auto-trailing-slash", "force-trailing-slash", "drop-trailing-slash", "none".
  final pulumi.Input<String?>? htmlHandling,

  /// Determines the response when a request does not match a static asset, and there is no Worker script.
  /// Available values: "none", "404-page", "single-page-application".
  final pulumi.Input<String?>? notFoundHandling,

  /// When a boolean true, requests will always invoke the Worker script. Otherwise, attempt to serve an asset matching the request, falling back to the Worker script. When a list of strings, contains path rules to control routing to either the Worker or assets. Glob (*) and negative (!) rules are supported. Rules must start with either '/' or '!/'. At least one non-negative rule must be provided, and negative rules have higher precedence than non-negative rules.
  final pulumi.Input<dynamic>? runWorkerFirst,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePath': ?basePath,
      'htmlHandling': ?htmlHandling,
      'notFoundHandling': ?notFoundHandling,
      'runWorkerFirst': ?runWorkerFirst,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePath: pulumi.decodeOptionalInput(
        map['basePath'],
        pulumi.decodeString,
      ),
      htmlHandling: pulumi.decodeOptionalInput(
        map['htmlHandling'],
        pulumi.decodeString,
      ),
      notFoundHandling: pulumi.decodeOptionalInput(
        map['notFoundHandling'],
        pulumi.decodeString,
      ),
      runWorkerFirst: pulumi.decodeOptionalInput(
        map['runWorkerFirst'],
        (value) => value,
      ),
    );
  }
}
