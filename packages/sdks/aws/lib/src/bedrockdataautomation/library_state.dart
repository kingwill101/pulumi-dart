// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'library_encryption_configuration.dart';
import 'library_entity_type.dart';
import 'library_timeouts.dart';

/// Input properties used for looking up and filtering Library resources.
class const LibraryState({
  /// ARN of the library.
  final pulumi.Input<String?>? arn,

  /// Time the library was created, in RFC3339 format.
  final pulumi.Input<String?>? creationTime,

  /// Description of the library. Removing the description forces a new resource, because the service can't remove a description from an existing library.
  final pulumi.Input<String?>? description,

  /// Encryption settings for the library. Changing this block forces a new resource. See `encryptionConfiguration` Block below.
  final pulumi.Input<LibraryEncryptionConfiguration?>? encryptionConfiguration,

  /// Entity types in the library. See `entityTypes` Block below.
  final pulumi.Input<List<LibraryEntityType>?>? entityTypes,

  /// Name of the library. Changing this value forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the library.
  final pulumi.Input<String?>? status,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<LibraryTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'description': ?description,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LibraryEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'entityTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<LibraryEntityType>,
            List<Map<String, dynamic>>
          >(
            entityTypes,
            (value) =>
                pulumi.Input.encodeList<
                  LibraryEntityType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            LibraryTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        LibraryEncryptionConfiguration.fromMap,
      ),
      entityTypes: pulumi.decodeOptionalInput(
        map['entityTypes'],
        (value) => pulumi.decodeObjectList(value, LibraryEntityType.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        LibraryTimeouts.fromMap,
      ),
    );
  }
}
