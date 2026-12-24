// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_xen_commandline_arg.dart';

class const DomainXenCommandline({
  /// Lists additional command-line arguments to pass to the Xen qemu device model in order.
  ///
  /// See: &lt;https://libvirt.org/drvxen.html&gt;
  final pulumi.Input<List<DomainXenCommandlineArg>?>? args,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainXenCommandlineArg>,
            List<Map<String, dynamic>>
          >(
            args,
            (value) =>
                pulumi.Input.encodeList<
                  DomainXenCommandlineArg,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) =>
            pulumi.decodeObjectList(value, DomainXenCommandlineArg.fromMap),
      ),
    );
  }
}
