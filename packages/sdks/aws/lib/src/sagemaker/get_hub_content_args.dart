// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sagemaker_get_hub_content_get_hub_content_args_doc}
/// Arguments for getHubContent.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_get_hub_content_get_hub_content_args_doc}
class const GetHubContentArgs({
  /// Name of the hub content.
  required final pulumi.Input<String> hubContentName,

  /// Type of the hub content. Valid values: `Model`, `Notebook`, `ModelReference`, `DataSet`, `JsonDoc`.
  required final pulumi.Input<String> hubContentType,

  /// Version of the hub content. Defaults to the latest version.
  final pulumi.Input<String?>? hubContentVersion,

  /// Name of the hub that contains the content.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> hubName,

  /// Region where this data source will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubContentName': hubContentName,
      'hubContentType': hubContentType,
      'hubContentVersion': ?hubContentVersion,
      'hubName': hubName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubContentName: pulumi.decodeInput(
        map['hubContentName'],
        pulumi.decodeString,
      ),
      hubContentType: pulumi.decodeInput(
        map['hubContentType'],
        pulumi.decodeString,
      ),
      hubContentVersion: pulumi.decodeOptionalInput(
        map['hubContentVersion'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
