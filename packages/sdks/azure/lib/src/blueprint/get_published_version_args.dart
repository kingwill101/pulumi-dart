// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_blueprint_get_published_version_get_published_version_args_doc}
/// Arguments for getPublishedVersion.
/// {@endtemplate}
/// {@macro pulumi_blueprint_get_published_version_get_published_version_args_doc}
class const GetPublishedVersionArgs({
  /// The name of the Blueprint Definition
  required final pulumi.Input<String> blueprintName,

  /// The ID of the Management Group / Subscription where this Blueprint Definition is stored.
  required final pulumi.Input<String> scopeId,

  /// The Version name of the Published Version of the Blueprint Definition
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueprintName': blueprintName,
      'scopeId': scopeId,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueprintName: pulumi.decodeInput(
        map['blueprintName'],
        pulumi.decodeString,
      ),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
