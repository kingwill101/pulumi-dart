// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_domain_controller_response.dart';

/// Details about the Active Directory domain controllers associated with this AD connector instance
class const ActiveDirectoryDomainControllersResponse({
  /// Information about the Primary Domain Controller (PDC) in the AD domain.
  final pulumi.Input<ActiveDirectoryDomainControllerResponse?>?
  primaryDomainController,

  /// null
  final pulumi.Input<List<ActiveDirectoryDomainControllerResponse>?>?
  secondaryDomainControllers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryDomainController':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveDirectoryDomainControllerResponse,
            Map<String, dynamic>
          >(primaryDomainController, (value) => value.toMap()),
      'secondaryDomainControllers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActiveDirectoryDomainControllerResponse>,
            List<Map<String, dynamic>>
          >(
            secondaryDomainControllers,
            (value) =>
                pulumi.Input.encodeList<
                  ActiveDirectoryDomainControllerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryDomainController: pulumi.decodeOptionalObjectInput(
        map['primaryDomainController'],
        ActiveDirectoryDomainControllerResponse.fromMap,
      ),
      secondaryDomainControllers: pulumi.decodeOptionalInput(
        map['secondaryDomainControllers'],
        (value) => pulumi.decodeObjectList(
          value,
          ActiveDirectoryDomainControllerResponse.fromMap,
        ),
      ),
    );
  }
}
