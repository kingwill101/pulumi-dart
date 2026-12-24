// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_resource_requirements_response.dart';

/// Result data returned by getLicense.
class const GetLicenseResult({
  /// Deprecated. This field no longer reflects whether a license charges a usage fee.
  final bool? chargesUseFee,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional textual description of the resource; provided by the client when the resource is created.
  final String? description,

  /// Type of resource. Always compute#license for licenses.
  final String? kind,

  /// The unique code used to attach this license to images, snapshots, and disks.
  final String? licenseCode,

  /// Name of the resource. The name must be 1-63 characters long and comply with RFC1035.
  final String? name,
  final LicenseResourceRequirementsResponse? resourceRequirements,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// If false, licenses will not be copied from the source resource when creating an image from a disk, disk from snapshot, or snapshot from disk.
  final bool? transferable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chargesUseFee': ?chargesUseFee,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'kind': ?kind,
      'licenseCode': ?licenseCode,
      'name': ?name,
      'resourceRequirements': ?resourceRequirements?.toMap(),
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'transferable': ?transferable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chargesUseFee: pulumi.decodeOptional(
        map['chargesUseFee'],
        pulumi.decodeBool,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      licenseCode: pulumi.decodeOptional(
        map['licenseCode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceRequirements: pulumi.decodeNullableObject(
        map['resourceRequirements'],
        LicenseResourceRequirementsResponse.fromMap,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      transferable: pulumi.decodeOptional(
        map['transferable'],
        pulumi.decodeBool,
      ),
    );
  }
}
