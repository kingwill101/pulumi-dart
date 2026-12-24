// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering V2UserJourney resources.
class const V2UserJourneyState({
  /// Description of the user journey.
  final pulumi.Input<String?>? description,

  /// Name of the user journey.
  final pulumi.Input<String?>? name,

  /// ARN of the resilience policy to associate with this user journey.
  final pulumi.Input<String?>? policyArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the system this user journey belongs to. Changing this value requires creating a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? systemArn,

  /// Unique identifier of the user journey.
  final pulumi.Input<String?>? userJourneyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'policyArn': ?policyArn,
      'region': ?region,
      'systemArn': ?systemArn,
      'userJourneyId': ?userJourneyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyArn: pulumi.decodeOptionalInput(
        map['policyArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      systemArn: pulumi.decodeOptionalInput(
        map['systemArn'],
        pulumi.decodeString,
      ),
      userJourneyId: pulumi.decodeOptionalInput(
        map['userJourneyId'],
        pulumi.decodeString,
      ),
    );
  }
}
