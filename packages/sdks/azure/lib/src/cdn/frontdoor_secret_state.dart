// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_secret_secret.dart';

/// Input properties used for looking up and filtering FrontdoorSecret resources.
class const FrontdoorSecretState({
  /// The Resource ID of the Front Door Profile. Changing this forces a new Front Door Secret to be created.
  final pulumi.Input<String?>? cdnFrontdoorProfileId,

  /// The name of the Front Door Profile containing this Front Door Secret.
  final pulumi.Input<String?>? cdnFrontdoorProfileName,

  /// The name which should be used for this Front Door Secret. Possible values must start with a letter or a number, only contain letters, numbers and hyphens and have a length of between 2 and 260 characters. Changing this forces a new Front Door Secret to be created.
  final pulumi.Input<String?>? name,

  /// A `secret` block as defined below. Changing this forces a new Front Door Secret to be created.
  final pulumi.Input<FrontdoorSecretSecret?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': ?cdnFrontdoorProfileId,
      'cdnFrontdoorProfileName': ?cdnFrontdoorProfileName,
      'name': ?name,
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorSecretSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeOptionalInput(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      cdnFrontdoorProfileName: pulumi.decodeOptionalInput(
        map['cdnFrontdoorProfileName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        FrontdoorSecretSecret.fromMap,
      ),
    );
  }
}
