// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerVersionsResultAssetsConfig({
  /// The public URL path prefix under which assets are served. A null request value resets it to `/`; responses represent the root as `/`. All versions in a gradual deployment must use the same canonical value. To change it, first deploy the version containing the change at 100%.
  required final pulumi.Input<String> basePath,

  /// Determines the redirects and rewrites of requests for HTML content.
  /// Available values: "auto-trailing-slash", "force-trailing-slash", "drop-trailing-slash", "none".
  required final pulumi.Input<String> htmlHandling,

  /// Determines the response when a request does not match a static asset, and there is no Worker script.
  /// Available values: "none", "404-page", "single-page-application".
  required final pulumi.Input<String> notFoundHandling,

  /// Contains a list path rules to control routing to either the Worker or assets. Glob (*) and negative (!) rules are supported. Rules must start with either '/' or '!/'. At least one non-negative rule must be provided, and negative rules have higher precedence than non-negative rules.
  required final pulumi.Input<List<String>> runWorkerFirsts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePath': basePath,
      'htmlHandling': htmlHandling,
      'notFoundHandling': notFoundHandling,
      'runWorkerFirsts': runWorkerFirsts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePath: pulumi.decodeInput(map['basePath'], pulumi.decodeString),
      htmlHandling: pulumi.decodeInput(
        map['htmlHandling'],
        pulumi.decodeString,
      ),
      notFoundHandling: pulumi.decodeInput(
        map['notFoundHandling'],
        pulumi.decodeString,
      ),
      runWorkerFirsts: pulumi.decodeInput(
        map['runWorkerFirsts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
