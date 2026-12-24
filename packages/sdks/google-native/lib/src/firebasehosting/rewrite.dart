// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_rewrite.dart';

/// A [`Rewrite`](https://firebase.google.com/docs/hosting/full-config#rewrites) specifies a URL pattern that, if matched to the request URL path, triggers Hosting to respond as if the service were given the specified destination URL.
class const Rewrite({
  /// The request will be forwarded to Firebase Dynamic Links.
  final pulumi.Input<bool?>? dynamicLinks,

  /// The function to proxy requests to. Must match the exported function name exactly.
  final pulumi.Input<String?>? function,

  /// Optional. Specify a Cloud region for rewritten Functions invocations. If not provided, defaults to us-central1.
  final pulumi.Input<String?>? functionRegion,

  /// The user-supplied [glob](https://firebase.google.com/docs/hosting/full-config#glob_pattern_matching) to match against the request URL path.
  final pulumi.Input<String?>? glob,

  /// The URL path to rewrite the request to.
  final pulumi.Input<String?>? path,

  /// The user-supplied RE2 regular expression to match against the request URL path.
  final pulumi.Input<String?>? regex,

  /// The request will be forwarded to Cloud Run.
  final pulumi.Input<CloudRunRewrite?>? run,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicLinks': ?dynamicLinks,
      'function': ?function,
      'functionRegion': ?functionRegion,
      'glob': ?glob,
      'path': ?path,
      'regex': ?regex,
      'run':
          ?pulumi.Input.mapOptionalInputValue<
            CloudRunRewrite,
            Map<String, dynamic>
          >(run, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicLinks: pulumi.decodeOptionalInput(
        map['dynamicLinks'],
        pulumi.decodeBool,
      ),
      function: pulumi.decodeOptionalInput(
        map['function'],
        pulumi.decodeString,
      ),
      functionRegion: pulumi.decodeOptionalInput(
        map['functionRegion'],
        pulumi.decodeString,
      ),
      glob: pulumi.decodeOptionalInput(map['glob'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
      run: pulumi.decodeOptionalObjectInput(
        map['run'],
        CloudRunRewrite.fromMap,
      ),
    );
  }
}
