// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_test_encryption.dart';
import 'load_test_identity.dart';

/// Input properties used for looking up and filtering LoadTest resources.
class const LoadTestState({
  /// Resource data plane URI.
  final pulumi.Input<String?>? dataPlaneUri,

  /// Description of the resource.
  final pulumi.Input<String?>? description,

  /// An `encryption` block as defined below. Changing this forces a new Load Test to be created.
  final pulumi.Input<LoadTestEncryption?>? encryption,

  /// An `identity` block as defined below. Specifies the Managed Identity which should be assigned to this Load Test.
  final pulumi.Input<LoadTestIdentity?>? identity,

  /// The Azure Region where the Load Test should exist. Changing this forces a new Load Test to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of this Load Test. Changing this forces a new Load Test to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group within which this Load Test should exist. Changing this forces a new Load Test to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Load Test.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPlaneUri': ?dataPlaneUri,
      'description': ?description,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            LoadTestEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            LoadTestIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPlaneUri: pulumi.decodeOptionalInput(
        map['dataPlaneUri'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        LoadTestEncryption.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        LoadTestIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
