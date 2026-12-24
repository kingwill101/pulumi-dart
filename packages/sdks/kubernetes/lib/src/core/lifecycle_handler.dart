// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_action.dart';
import 'httpget_action.dart';
import 'sleep_action.dart';
import 'tcpsocket_action.dart';

/// LifecycleHandler defines a specific action that should be taken in a lifecycle hook. One and only one of the fields, except TCPSocket must be specified.
class const LifecycleHandler({
  /// Exec specifies a command to execute in the container.
  final pulumi.Input<ExecAction?>? exec,

  /// HTTPGet specifies an HTTP GET request to perform.
  final pulumi.Input<HTTPGetAction?>? httpGet,

  /// Sleep represents a duration that the container should sleep.
  final pulumi.Input<SleepAction?>? sleep,

  /// Deprecated. TCPSocket is NOT supported as a LifecycleHandler and kept for backward compatibility. There is no validation of this field and lifecycle hooks will fail at runtime when it is specified.
  final pulumi.Input<TCPSocketAction?>? tcpSocket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          ?pulumi.Input.mapOptionalInputValue<ExecAction, Map<String, dynamic>>(
            exec,
            (value) => value.toMap(),
          ),
      'httpGet':
          ?pulumi.Input.mapOptionalInputValue<
            HTTPGetAction,
            Map<String, dynamic>
          >(httpGet, (value) => value.toMap()),
      'sleep':
          ?pulumi.Input.mapOptionalInputValue<
            SleepAction,
            Map<String, dynamic>
          >(sleep, (value) => value.toMap()),
      'tcpSocket':
          ?pulumi.Input.mapOptionalInputValue<
            TCPSocketAction,
            Map<String, dynamic>
          >(tcpSocket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeOptionalObjectInput(map['exec'], ExecAction.fromMap),
      httpGet: pulumi.decodeOptionalObjectInput(
        map['httpGet'],
        HTTPGetAction.fromMap,
      ),
      sleep: pulumi.decodeOptionalObjectInput(
        map['sleep'],
        SleepAction.fromMap,
      ),
      tcpSocket: pulumi.decodeOptionalObjectInput(
        map['tcpSocket'],
        TCPSocketAction.fromMap,
      ),
    );
  }
}
