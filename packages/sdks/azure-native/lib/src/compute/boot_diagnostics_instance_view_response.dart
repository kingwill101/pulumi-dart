// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_view_status_response.dart';

/// The instance view of a virtual machine boot diagnostics.
class const BootDiagnosticsInstanceViewResponse({
  /// The console screenshot blob URI. **Note:** This will **not** be set if boot diagnostics is currently enabled with managed storage.
  required final pulumi.Input<String> consoleScreenshotBlobUri,

  /// The serial console log blob Uri. **Note:** This will **not** be set if boot diagnostics is currently enabled with managed storage.
  required final pulumi.Input<String> serialConsoleLogBlobUri,

  /// The boot diagnostics status information for the VM. **Note:** It will be set only if there are errors encountered in enabling boot diagnostics.
  required final pulumi.Input<InstanceViewStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consoleScreenshotBlobUri': consoleScreenshotBlobUri,
      'serialConsoleLogBlobUri': serialConsoleLogBlobUri,
      'status':
          pulumi.Input.mapInputValue<
            InstanceViewStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleScreenshotBlobUri: pulumi.decodeInput(
        map['consoleScreenshotBlobUri'],
        pulumi.decodeString,
      ),
      serialConsoleLogBlobUri: pulumi.decodeInput(
        map['serialConsoleLogBlobUri'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        InstanceViewStatusResponse.fromMap,
      ),
    );
  }
}
