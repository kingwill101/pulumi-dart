// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain_state.dart';

/// Custom domain information.
class const CustomDomain({
  /// Domain name.
  final pulumi.Input<String?>? domain,

  /// Domain state.
  final pulumi.Input<CustomDomainState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'state': ?pulumi.Input.mapOptionalInputValue<CustomDomainState, String>(
        state,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        CustomDomainState.fromValue,
      ),
    );
  }
}
