// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains the versioned name and the URL for one SearchParameter.
class const SearchParameterResponse({
  /// The canonical url of the search parameter resource.
  required final pulumi.Input<String> canonicalUrl,

  /// The versioned name of the search parameter resource. The format is projects/{project-id}/locations/{location}/datasets/{dataset-id}/fhirStores/{fhirStore-id}/fhir/SearchParameter/{resource-id}/_history/{version-id} For fhir stores with disable_resource_versioning=true, the format is projects/{project-id}/locations/{location}/datasets/{dataset-id}/fhirStores/{fhirStore-id}/fhir/SearchParameter/{resource-id}/
  required final pulumi.Input<String> parameter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalUrl': canonicalUrl,
      'parameter': parameter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalUrl: pulumi.decodeInput(
        map['canonicalUrl'],
        pulumi.decodeString,
      ),
      parameter: pulumi.decodeInput(map['parameter'], pulumi.decodeString),
    );
  }
}
