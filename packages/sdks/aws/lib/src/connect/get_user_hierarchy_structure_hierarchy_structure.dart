// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_hierarchy_structure_hierarchy_structure_level_fife.dart';
import 'get_user_hierarchy_structure_hierarchy_structure_level_four.dart';
import 'get_user_hierarchy_structure_hierarchy_structure_level_one.dart';
import 'get_user_hierarchy_structure_hierarchy_structure_level_three.dart';
import 'get_user_hierarchy_structure_hierarchy_structure_level_two.dart';

class const GetUserHierarchyStructureHierarchyStructure({
  /// Details of level five. See below.
  required final pulumi.Input<
    List<GetUserHierarchyStructureHierarchyStructureLevelFife>
  >
  levelFives,

  /// Details of level four. See below.
  required final pulumi.Input<
    List<GetUserHierarchyStructureHierarchyStructureLevelFour>
  >
  levelFours,

  /// Details of level one. See below.
  required final pulumi.Input<
    List<GetUserHierarchyStructureHierarchyStructureLevelOne>
  >
  levelOnes,

  /// Details of level three. See below.
  required final pulumi.Input<
    List<GetUserHierarchyStructureHierarchyStructureLevelThree>
  >
  levelThrees,

  /// Details of level two. See below.
  required final pulumi.Input<
    List<GetUserHierarchyStructureHierarchyStructureLevelTwo>
  >
  levelTwos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'levelFives':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyStructureHierarchyStructureLevelFife>,
            List<Map<String, dynamic>>
          >(
            levelFives,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyStructureHierarchyStructureLevelFife,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'levelFours':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyStructureHierarchyStructureLevelFour>,
            List<Map<String, dynamic>>
          >(
            levelFours,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyStructureHierarchyStructureLevelFour,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'levelOnes':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyStructureHierarchyStructureLevelOne>,
            List<Map<String, dynamic>>
          >(
            levelOnes,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyStructureHierarchyStructureLevelOne,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'levelThrees':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyStructureHierarchyStructureLevelThree>,
            List<Map<String, dynamic>>
          >(
            levelThrees,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyStructureHierarchyStructureLevelThree,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'levelTwos':
          pulumi.Input.mapInputValue<
            List<GetUserHierarchyStructureHierarchyStructureLevelTwo>,
            List<Map<String, dynamic>>
          >(
            levelTwos,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserHierarchyStructureHierarchyStructureLevelTwo,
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
          GetUserHierarchyStructureHierarchyStructureLevelFife.fromMap,
        ),
      ),
      levelFours: pulumi.decodeInput(
        map['levelFours'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyStructureHierarchyStructureLevelFour.fromMap,
        ),
      ),
      levelOnes: pulumi.decodeInput(
        map['levelOnes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyStructureHierarchyStructureLevelOne.fromMap,
        ),
      ),
      levelThrees: pulumi.decodeInput(
        map['levelThrees'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyStructureHierarchyStructureLevelThree.fromMap,
        ),
      ),
      levelTwos: pulumi.decodeInput(
        map['levelTwos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserHierarchyStructureHierarchyStructureLevelTwo.fromMap,
        ),
      ),
    );
  }
}
