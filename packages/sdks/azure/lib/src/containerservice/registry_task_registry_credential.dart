// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_task_registry_credential_custom.dart';
import 'registry_task_registry_credential_source.dart';

class const RegistryTaskRegistryCredential({
  /// One or more `custom` blocks as defined above.
  final pulumi.Input<List<RegistryTaskRegistryCredentialCustom>?>? customs,

  /// One `source` block as defined below.
  final pulumi.Input<RegistryTaskRegistryCredentialSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customs':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryTaskRegistryCredentialCustom>,
            List<Map<String, dynamic>>
          >(
            customs,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryTaskRegistryCredentialCustom,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskRegistryCredentialSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customs: pulumi.decodeOptionalInput(
        map['customs'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryTaskRegistryCredentialCustom.fromMap,
        ),
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        RegistryTaskRegistryCredentialSource.fromMap,
      ),
    );
  }
}
