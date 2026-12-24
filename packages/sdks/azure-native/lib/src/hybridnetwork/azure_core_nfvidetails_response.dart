// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Azure Core NFVI detail.
class const AzureCoreNFVIDetailsResponse({
  /// Location of the Azure core.
  final pulumi.Input<String?>? location,

  /// Name of the nfvi.
  final pulumi.Input<String?>? name,

  /// The NFVI type.
  /// Expected value is 'AzureCore'.
  required final pulumi.Input<String> nfviType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'nfviType': nfviType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nfviType: pulumi.decodeInput(map['nfviType'], pulumi.decodeString),
    );
  }
}
