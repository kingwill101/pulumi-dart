// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_service_spec_provider.dart';

class const GetVirtualServiceSpec({
  required final pulumi.Input<List<GetVirtualServiceSpecProvider>> providers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'providers':
          pulumi.Input.mapInputValue<
            List<GetVirtualServiceSpecProvider>,
            List<Map<String, dynamic>>
          >(
            providers,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualServiceSpecProvider,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providers: pulumi.decodeInput(
        map['providers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualServiceSpecProvider.fromMap,
        ),
      ),
    );
  }
}
