// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomActionTypeSettings({
  /// The URL returned to the AWS CodePipeline console that provides a deep link to the resources of the external system.
  final pulumi.Input<String?>? entityUrlTemplate,

  /// The URL returned to the AWS CodePipeline console that contains a link to the top-level landing page for the external system.
  final pulumi.Input<String?>? executionUrlTemplate,

  /// The URL returned to the AWS CodePipeline console that contains a link to the page where customers can update or change the configuration of the external action.
  final pulumi.Input<String?>? revisionUrlTemplate,

  /// The URL of a sign-up page where users can sign up for an external service and perform initial configuration of the action provided by that service.
  final pulumi.Input<String?>? thirdPartyConfigurationUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityUrlTemplate': ?entityUrlTemplate,
      'executionUrlTemplate': ?executionUrlTemplate,
      'revisionUrlTemplate': ?revisionUrlTemplate,
      'thirdPartyConfigurationUrl': ?thirdPartyConfigurationUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityUrlTemplate: pulumi.decodeOptionalInput(
        map['entityUrlTemplate'],
        pulumi.decodeString,
      ),
      executionUrlTemplate: pulumi.decodeOptionalInput(
        map['executionUrlTemplate'],
        pulumi.decodeString,
      ),
      revisionUrlTemplate: pulumi.decodeOptionalInput(
        map['revisionUrlTemplate'],
        pulumi.decodeString,
      ),
      thirdPartyConfigurationUrl: pulumi.decodeOptionalInput(
        map['thirdPartyConfigurationUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
