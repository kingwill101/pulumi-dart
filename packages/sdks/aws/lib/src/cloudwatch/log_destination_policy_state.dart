// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LogDestinationPolicy resources.
class const LogDestinationPolicyState({
  /// The policy document. This is a JSON formatted string.
  final pulumi.Input<String?>? accessPolicy,

  /// A name for the subscription filter
  final pulumi.Input<String?>? destinationName,

  /// Specify true if you are updating an existing destination policy to grant permission to an organization ID instead of granting permission to individual AWS accounts.
  final pulumi.Input<bool?>? forceUpdate,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicy': ?accessPolicy,
      'destinationName': ?destinationName,
      'forceUpdate': ?forceUpdate,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicy: pulumi.decodeOptionalInput(
        map['accessPolicy'],
        pulumi.decodeString,
      ),
      destinationName: pulumi.decodeOptionalInput(
        map['destinationName'],
        pulumi.decodeString,
      ),
      forceUpdate: pulumi.decodeOptionalInput(
        map['forceUpdate'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
