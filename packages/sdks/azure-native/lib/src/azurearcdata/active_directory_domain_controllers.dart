// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_domain_controller.dart';

/// Details about the Active Directory domain controllers associated with this AD connector instance
class const ActiveDirectoryDomainControllers({
  /// Information about the Primary Domain Controller (PDC) in the AD domain.
  final pulumi.Input<ActiveDirectoryDomainController?>? primaryDomainController,

  /// null
  final pulumi.Input<List<ActiveDirectoryDomainController>?>?
  secondaryDomainControllers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryDomainController':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveDirectoryDomainController,
            Map<String, dynamic>
          >(primaryDomainController, (value) => value.toMap()),
      'secondaryDomainControllers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActiveDirectoryDomainController>,
            List<Map<String, dynamic>>
          >(
            secondaryDomainControllers,
            (value) =>
                pulumi.Input.encodeList<
                  ActiveDirectoryDomainController,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryDomainController: pulumi.decodeOptionalObjectInput(
        map['primaryDomainController'],
        ActiveDirectoryDomainController.fromMap,
      ),
      secondaryDomainControllers: pulumi.decodeOptionalInput(
        map['secondaryDomainControllers'],
        (value) => pulumi.decodeObjectList(
          value,
          ActiveDirectoryDomainController.fromMap,
        ),
      ),
    );
  }
}
