// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_server_type_location.dart';

/// Result data returned by getServerType.
class const GetServerTypeResult({
  /// Architecture of the cpu for a Server of this type.
  final String? architecture,

  /// Category of the Server Type.
  final String? category,

  /// Number of cpu cores for a Server of this type.
  final int? cores,

  /// Type of cpu for a Server of this type.
  final String? cpuType,

  /// Date of the Server Type deprecation announcement.
  final String? deprecationAnnounced,

  /// Description of the Server Type.
  final String? description,

  /// Disk size in GB for a Server of this type.
  final int? disk,

  /// ID of the Server Type.
  final int? id,
  final int? includedTraffic,

  /// Whether the Server Type is deprecated.
  final bool? isDeprecated,

  /// List of supported Locations for this Server Type.
  final List<GetServerTypeLocation>? locations,

  /// Memory in GB for a Server of this type.
  final int? memory,

  /// Name of the Server Type.
  final String? name,

  /// Type of boot drive for a Server of this type.
  final String? storageType,

  /// Date of the Server Type removal. After this date, the Server Type cannot be used anymore.
  final String? unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': ?architecture,
      'category': ?category,
      'cores': ?cores,
      'cpuType': ?cpuType,
      'deprecationAnnounced': ?deprecationAnnounced,
      'description': ?description,
      'disk': ?disk,
      'id': ?id,
      'includedTraffic': ?includedTraffic,
      'isDeprecated': ?isDeprecated,
      'locations': ?switch (locations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServerTypeLocation, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'memory': ?memory,
      'name': ?name,
      'storageType': ?storageType,
      'unavailableAfter': ?unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptional(
        map['architecture'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      cores: pulumi.decodeOptional(map['cores'], pulumi.decodeInt),
      cpuType: pulumi.decodeOptional(map['cpuType'], pulumi.decodeString),
      deprecationAnnounced: pulumi.decodeOptional(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disk: pulumi.decodeOptional(map['disk'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      includedTraffic: pulumi.decodeOptional(
        map['includedTraffic'],
        pulumi.decodeInt,
      ),
      isDeprecated: pulumi.decodeOptional(
        map['isDeprecated'],
        pulumi.decodeBool,
      ),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) =>
            pulumi.decodeObjectList(value, GetServerTypeLocation.fromMap),
      ),
      memory: pulumi.decodeOptional(map['memory'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      storageType: pulumi.decodeOptional(
        map['storageType'],
        pulumi.decodeString,
      ),
      unavailableAfter: pulumi.decodeOptional(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
