// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuestPoliciesRecipeArtifactRemote({
  /// Must be provided if allowInsecure is false. SHA256 checksum in hex format, to compare to the checksum of the artifact.
  /// If the checksum is not empty and it doesn't match the artifact then the recipe installation fails before running any
  /// of the steps.
  final pulumi.Input<String?>? checkSum,

  /// URI from which to fetch the object. It should contain both the protocol and path following the format {protocol}://{location}.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'checkSum': ?checkSum, 'uri': ?uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkSum: pulumi.decodeOptionalInput(
        map['checkSum'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
