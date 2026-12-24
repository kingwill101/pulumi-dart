// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'available_patch_summary_response.dart';
import 'instance_view_status_response.dart';
import 'last_patch_installation_summary_response.dart';

/// The status of virtual machine patch operations.
class const VirtualMachinePatchStatusResponse({
  /// The available patch summary of the latest assessment operation for the virtual machine.
  final pulumi.Input<AvailablePatchSummaryResponse?>? availablePatchSummary,

  /// The enablement status of the specified patchMode
  required final pulumi.Input<List<InstanceViewStatusResponse>>
  configurationStatuses,

  /// The installation summary of the latest installation operation for the virtual machine.
  final pulumi.Input<LastPatchInstallationSummaryResponse?>?
  lastPatchInstallationSummary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availablePatchSummary':
          ?pulumi.Input.mapOptionalInputValue<
            AvailablePatchSummaryResponse,
            Map<String, dynamic>
          >(availablePatchSummary, (value) => value.toMap()),
      'configurationStatuses':
          pulumi.Input.mapInputValue<
            List<InstanceViewStatusResponse>,
            List<Map<String, dynamic>>
          >(
            configurationStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceViewStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastPatchInstallationSummary':
          ?pulumi.Input.mapOptionalInputValue<
            LastPatchInstallationSummaryResponse,
            Map<String, dynamic>
          >(lastPatchInstallationSummary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availablePatchSummary: pulumi.decodeOptionalObjectInput(
        map['availablePatchSummary'],
        AvailablePatchSummaryResponse.fromMap,
      ),
      configurationStatuses: pulumi.decodeInput(
        map['configurationStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
      lastPatchInstallationSummary: pulumi.decodeOptionalObjectInput(
        map['lastPatchInstallationSummary'],
        LastPatchInstallationSummaryResponse.fromMap,
      ),
    );
  }
}
