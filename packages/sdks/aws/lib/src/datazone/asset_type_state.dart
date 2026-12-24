// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_type_forms_input.dart';
import 'asset_type_timeouts.dart';

/// Input properties used for looking up and filtering AssetType resources.
class const AssetTypeState({
  /// The timestamp when the custom asset type was created.
  final pulumi.Input<String?>? createdAt,

  /// The user who created the custom asset type.
  final pulumi.Input<String?>? createdBy,

  /// The description of the custom asset type.
  final pulumi.Input<String?>? description,

  /// The unique identifier of the Amazon DataZone domain where the custom asset type is being created.
  final pulumi.Input<String?>? domainIdentifier,

  /// The metadata forms that are to be attached to the custom asset type.
  final pulumi.Input<List<AssetTypeFormsInput>?>? formsInputs,

  /// The name of the custom asset type.
  final pulumi.Input<String?>? name,

  /// The unique identifier of the Amazon DataZone project that owns the custom asset type.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? owningProjectIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The revision of the asset type.
  final pulumi.Input<String?>? revision,
  final pulumi.Input<AssetTypeTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'description': ?description,
      'domainIdentifier': ?domainIdentifier,
      'formsInputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetTypeFormsInput>,
            List<Map<String, dynamic>>
          >(
            formsInputs,
            (value) =>
                pulumi.Input.encodeList<
                  AssetTypeFormsInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'owningProjectIdentifier': ?owningProjectIdentifier,
      'region': ?region,
      'revision': ?revision,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AssetTypeTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeOptionalInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      formsInputs: pulumi.decodeOptionalInput(
        map['formsInputs'],
        (value) => pulumi.decodeObjectList(value, AssetTypeFormsInput.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owningProjectIdentifier: pulumi.decodeOptionalInput(
        map['owningProjectIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AssetTypeTimeouts.fromMap,
      ),
    );
  }
}
