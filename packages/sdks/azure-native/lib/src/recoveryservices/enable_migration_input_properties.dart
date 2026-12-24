// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cbt_enable_migration_input.dart';

/// Enable migration input properties.
class const EnableMigrationInputProperties({
  /// The policy Id.
  required final pulumi.Input<String> policyId,

  /// The provider specific details.
  required final pulumi.Input<VMwareCbtEnableMigrationInput>
  providerSpecificDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyId': policyId,
      'providerSpecificDetails':
          pulumi.Input.mapInputValue<
            VMwareCbtEnableMigrationInput,
            Map<String, dynamic>
          >(providerSpecificDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      providerSpecificDetails: pulumi.decodeObjectInput(
        map['providerSpecificDetails'],
        VMwareCbtEnableMigrationInput.fromMap,
      ),
    );
  }
}
