// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_server_types_server_type_location.dart';

class const GetServerTypesServerType({
  /// Architecture of the cpu for a Server of this type.
  required final pulumi.Input<String> architecture,

  /// Category of the Server Type.
  required final pulumi.Input<String> category,

  /// Number of cpu cores for a Server of this type.
  required final pulumi.Input<int> cores,

  /// Type of cpu for a Server of this type.
  required final pulumi.Input<String> cpuType,

  /// Date of the Server Type deprecation announcement.
  required final pulumi.Input<String> deprecationAnnounced,

  /// Description of the Server Type.
  required final pulumi.Input<String> description,

  /// Disk size in GB for a Server of this type.
  required final pulumi.Input<int> disk,

  /// ID of the Server Type.
  required final pulumi.Input<int> id,
  required final pulumi.Input<int> includedTraffic,

  /// Whether the Server Type is deprecated.
  required final pulumi.Input<bool> isDeprecated,

  /// List of supported Locations for this Server Type.
  required final pulumi.Input<List<GetServerTypesServerTypeLocation>> locations,

  /// Memory in GB for a Server of this type.
  required final pulumi.Input<int> memory,

  /// Name of the Server Type.
  required final pulumi.Input<String> name,

  /// Type of boot drive for a Server of this type.
  required final pulumi.Input<String> storageType,

  /// Date of the Server Type removal. After this date, the Server Type cannot be used anymore.
  required final pulumi.Input<String> unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'category': category,
      'cores': cores,
      'cpuType': cpuType,
      'deprecationAnnounced': deprecationAnnounced,
      'description': description,
      'disk': disk,
      'id': id,
      'includedTraffic': includedTraffic,
      'isDeprecated': isDeprecated,
      'locations':
          pulumi.Input.mapInputValue<
            List<GetServerTypesServerTypeLocation>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  GetServerTypesServerTypeLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memory': memory,
      'name': name,
      'storageType': storageType,
      'unavailableAfter': unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      cores: pulumi.decodeInput(map['cores'], pulumi.decodeInt),
      cpuType: pulumi.decodeInput(map['cpuType'], pulumi.decodeString),
      deprecationAnnounced: pulumi.decodeInput(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disk: pulumi.decodeInput(map['disk'], pulumi.decodeInt),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      includedTraffic: pulumi.decodeInput(
        map['includedTraffic'],
        pulumi.decodeInt,
      ),
      isDeprecated: pulumi.decodeInput(map['isDeprecated'], pulumi.decodeBool),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerTypesServerTypeLocation.fromMap,
        ),
      ),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      storageType: pulumi.decodeInput(map['storageType'], pulumi.decodeString),
      unavailableAfter: pulumi.decodeInput(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
