// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'referenced_resource_response.dart';

/// The AzureOperatorNexusCluster NFVI detail.
class const AzureOperatorNexusClusterNFVIDetailsResponse({
  /// The reference to the custom location.
  final pulumi.Input<ReferencedResourceResponse?>? customLocationReference,

  /// Name of the nfvi.
  final pulumi.Input<String?>? name,

  /// The NFVI type.
  /// Expected value is 'AzureOperatorNexus'.
  required final pulumi.Input<String> nfviType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customLocationReference':
          ?pulumi.Input.mapOptionalInputValue<
            ReferencedResourceResponse,
            Map<String, dynamic>
          >(customLocationReference, (value) => value.toMap()),
      'name': ?name,
      'nfviType': nfviType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customLocationReference: pulumi.decodeOptionalObjectInput(
        map['customLocationReference'],
        ReferencedResourceResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nfviType: pulumi.decodeInput(map['nfviType'], pulumi.decodeString),
    );
  }
}
