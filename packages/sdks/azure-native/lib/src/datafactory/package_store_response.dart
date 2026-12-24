// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_reference_response.dart';

/// Package store for the SSIS integration runtime.
class const PackageStoreResponse({
  /// The name of the package store
  required final pulumi.Input<String> name,

  /// The package store linked service reference.
  required final pulumi.Input<EntityReferenceResponse>
  packageStoreLinkedService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'packageStoreLinkedService':
          pulumi.Input.mapInputValue<
            EntityReferenceResponse,
            Map<String, dynamic>
          >(packageStoreLinkedService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packageStoreLinkedService: pulumi.decodeObjectInput(
        map['packageStoreLinkedService'],
        EntityReferenceResponse.fromMap,
      ),
    );
  }
}
