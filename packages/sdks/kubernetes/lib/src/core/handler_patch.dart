// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exec_action_patch.dart';
import 'httpget_action_patch.dart';
import 'tcpsocket_action_patch.dart';

/// Handler defines a specific action that should be taken
class const HandlerPatch({
  /// One and only one of the following should be specified. Exec specifies the action to take.
  final pulumi.Input<ExecActionPatch?>? exec,

  /// HTTPGet specifies the http request to perform.
  final pulumi.Input<HTTPGetActionPatch?>? httpGet,

  /// TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
  final pulumi.Input<TCPSocketActionPatch?>? tcpSocket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exec':
          ?pulumi.Input.mapOptionalInputValue<
            ExecActionPatch,
            Map<String, dynamic>
          >(exec, (value) => value.toMap()),
      'httpGet':
          ?pulumi.Input.mapOptionalInputValue<
            HTTPGetActionPatch,
            Map<String, dynamic>
          >(httpGet, (value) => value.toMap()),
      'tcpSocket':
          ?pulumi.Input.mapOptionalInputValue<
            TCPSocketActionPatch,
            Map<String, dynamic>
          >(tcpSocket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exec: pulumi.decodeOptionalObjectInput(
        map['exec'],
        ExecActionPatch.fromMap,
      ),
      httpGet: pulumi.decodeOptionalObjectInput(
        map['httpGet'],
        HTTPGetActionPatch.fromMap,
      ),
      tcpSocket: pulumi.decodeOptionalObjectInput(
        map['tcpSocket'],
        TCPSocketActionPatch.fromMap,
      ),
    );
  }
}
