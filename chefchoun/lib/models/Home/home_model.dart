import '../Course/courses_model.dart';
import '../Farm/farm_model.dart';
import '../Slider/slider_model.dart';
import '../Studio/studio_model.dart';
import '../Tripe/tripe_model.dart';
import '../Workspace/workspace_model.dart';

class HomeModel {
  SliderModels? slider;
  TripeModels? trips;
  WorkSpaceModels? workSpace;
  CourseModels? course;
  FarmModels? farm;
  StudioModels? studio;

  HomeModel.fromJson(Map<String, dynamic> json) {
    slider = SliderModels.fromArray(json['sliders']);
    trips = TripeModels.fromArray(json['trips']);
    workSpace = WorkSpaceModels.fromArray(json['workspaces']);
    course = CourseModels.fromArray(json['cources']);
    farm = FarmModels.fromArray(json['farms']);
    studio = StudioModels.fromArray(json['studio']);
  }
}

// import '../Course/courses_model.dart';
// import '../Farm/farm_model.dart';
// import '../Slider/slider_model.dart';
// import '../Studio/studio_model.dart';
// import '../Tripe/tripe_model.dart';
// import '../Workspace/workspace_model.dart';

// class HomeModel {
//   List<SliderModel>? sliders;
//   List<TripeModel>? trips;
//   List<WorkSpaceModel>? workspaces;
//   List<CourseModel>? cources;
//   List<FarmModel>? farms;
//   List<StudioModel>? studio;

//   HomeModel(
//       {this.sliders,
//       this.trips,
//       this.workspaces,
//       this.cources,
//       this.farms,
//       this.studio});

//   HomeModel.fromJson(Map<String, dynamic> json) {
//     if (json['sliders'] != null) {
//       sliders = <SliderModel>[];
//       json['sliders'].forEach((v) {
//         sliders!.add(new SliderModel.fromJson(v));
//       });
//     }
//     if (json['trips'] != null) {
//       trips = <TripeModel>[];
//       json['trips'].forEach((v) {
//         trips!.add(new TripeModel.fromJson(v));
//       });
//     }
//     if (json['workspaces'] != null) {
//       workspaces = <WorkSpaceModel>[];
//       json['workspaces'].forEach((v) {
//         workspaces!.add(new WorkSpaceModel.fromJson(v));
//       });
//     }
//     if (json['cources'] != null) {
//       cources = <CourseModel>[];
//       json['cources'].forEach((v) {
//         cources!.add(new CourseModel.fromJson(v));
//       });
//     }
//     if (json['farms'] != null) {
//       farms = <FarmModel>[];
//       json['farms'].forEach((v) {
//         farms!.add(new FarmModel.fromJson(v));
//       });
//     }
//     if (json['studio'] != null) {
//       studio = <StudioModel>[];
//       json['studio'].forEach((v) {
//         studio!.add(new StudioModel.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();

//     if (this.sliders != null) {
//       data['sliders'] = this.sliders!.map((v) => v.toJson()).toList();
//     }
//     if (this.trips != null) {
//       data['trips'] = this.trips!.map((v) => v.toJson()).toList();
//     }
//     if (this.workspaces != null) {
//       data['workspaces'] = this.workspaces!.map((v) => v.toJson()).toList();
//     }
//     if (this.cources != null) {
//       data['cources'] = this.cources!.map((v) => v.toJson()).toList();
//     }
//     if (this.farms != null) {
//       data['farms'] = this.farms!.map((v) => v.toJson()).toList();
//     }
//     if (this.studio != null) {
//       data['studio'] = this.studio!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
