// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_get_log_view_iam_policy_get_log_view_iam_policy_args_doc}
/// Arguments for getLogViewIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_logging_get_log_view_iam_policy_get_log_view_iam_policy_args_doc}
class const GetLogViewIamPolicyArgs({
  /// The bucket of the resource Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> bucket,

  /// The location of the resource. The supported locations are: global, us-central1, us-east1, us-west1, asia-east1, europe-west1. Used to find the parent resource to bind the IAM policy to. If not specified,
  /// the value will be parsed from the identifier of the parent resource. If no location is provided in the parent identifier and no
  /// location is specified, it is taken from the provider configuration.
  final pulumi.Input<String?>? location,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> name,

  /// The parent of the resource. Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'location': ?location,
      'name': name,
      'parent': parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
    );
  }
}
