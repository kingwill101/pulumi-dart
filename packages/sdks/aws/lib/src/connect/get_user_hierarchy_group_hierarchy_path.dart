// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_hierarchy_group_hierarchy_path_level_fife.dart';
import 'get_user_hierarchy_group_hierarchy_path_level_four.dart';
import 'get_user_hierarchy_group_hierarchy_path_level_one.dart';
import 'get_user_hierarchy_group_hierarchy_path_level_three.dart';
import 'get_user_hierarchy_group_hierarchy_path_level_two.dart';

class const GetUserHierarchyGroupHierarchyPath({
  /// Details of level five. See below.
  required final pulumi.Input<List<GetUserHierarchyGroupHierarchyPathLevelFife>>
  levelFives,

  /// Details of level four. See below.
  required final pulumi.Input<List<GetUserHierarchyGroupHierarchyPathLevelFour>>
  levelFours,

  /// Details of level one. See below.
  required final pulumi.Input<List<GetUserHierarchyGroupHierarchyPathLevelOne>>
  levelOnes,

  /// Details of level three. See below.
  required final pulumi.Input<
    List<GetUserHierarchyGroupHierarchyPathLevelThree>
  >
  levelThrees,

  /// Details of level two. See below.
  required final pulumi.Input<List<GetUserHierarchyGroupHierarchyPathLevelTwo>>
  levelTwos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'levelFives':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyGroupHierarchyPathLevelFife>,
            List<Map<String, dynamic>>
          >(
            levelFives,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyGroupHierarchyPathLevelFife,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'levelFours':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyGroupHierarchyPathLevelFour>,
            List<Map<String, dynamic>>
          >(
            levelFours,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyGroupHierarchyPathLevelFour,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'levelOnes':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyGroupHierarchyPathLevelOne>,
            List<Map<String, dynamic>>
          >(
            levelOnes,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyGroupHierarchyPathLevelOne,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'levelThrees':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyGroupHierarchyPathLevelThree>,
            List<Map<String, dynamic>>
          >(
            levelThrees,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyGroupHierarchyPathLevelThree,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'levelTwos':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyGroupHierarchyPathLevelTwo>,
            List<Map<String, dynamic>>
          >(
            levelTwos,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyGroupHierarchyPathLevelTwo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      levelFives: pulumi.decodeInput(
        map['levelFives'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyGroupHierarchyPathLevelFife.fromMap,
        ),
      ),
      levelFours: pulumi.decodeInput(
        map['levelFours'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyGroupHierarchyPathLevelFour.fromMap,
        ),
      ),
      levelOnes: pulumi.decodeInput(
        map['levelOnes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyGroupHierarchyPathLevelOne.fromMap,
        ),
      ),
      levelThrees: pulumi.decodeInput(
        map['levelThrees'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyGroupHierarchyPathLevelThree.fromMap,
        ),
      ),
      levelTwos: pulumi.decodeInput(
        map['levelTwos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyGroupHierarchyPathLevelTwo.fromMap,
        ),
      ),
    );
  }
}
