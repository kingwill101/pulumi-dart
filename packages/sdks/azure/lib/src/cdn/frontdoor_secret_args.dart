// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_secret_secret.dart';

/// {@template pulumi_cdn_frontdoor_secret_frontdoor_secret_args_doc}
/// The set of arguments for FrontdoorSecret.
/// {@endtemplate}
/// {@macro pulumi_cdn_frontdoor_secret_frontdoor_secret_args_doc}
class const FrontdoorSecretArgs({
  /// The Resource ID of the Front Door Profile. Changing this forces a new Front Door Secret to be created.
  required final pulumi.Input<String> cdnFrontdoorProfileId,

  /// The name which should be used for this Front Door Secret. Possible values must start with a letter or a number, only contain letters, numbers and hyphens and have a length of between 2 and 260 characters. Changing this forces a new Front Door Secret to be created.
  final pulumi.Input<String?>? name,

  /// A `secret` block as defined below. Changing this forces a new Front Door Secret to be created.
  required final pulumi.Input<FrontdoorSecretSecret> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': cdnFrontdoorProfileId,
      'name': ?name,
      'secret':
          pulumi.Input.mapInputValue<
            FrontdoorSecretSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeInput(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeObjectInput(
        map['secret'],
        FrontdoorSecretSecret.fromMap,
      ),
    );
  }
}
