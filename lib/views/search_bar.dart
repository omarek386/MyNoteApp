import 'package:asfasfasf/controller/notes_controller.dart';
import 'package:asfasfasf/views/details_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:staggered_grid_view_flutter/widgets/staggered_grid_view.dart';
import 'package:staggered_grid_view_flutter/widgets/staggered_tile.dart';

class SearchBarDddd extends SearchDelegate {
  NotesController controller = Get.find<NotesController>();
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        Get.back();
      },
      icon: AnimatedIcon(
        icon: AnimatedIcons.arrow_menu,
        progress: transitionAnimation,
      ),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    throw UnimplementedError();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestList = query.isEmpty
        ? controller.notes
        : controller.notes.where(
            (element) {
              return element.title!
                      .toLowerCase()
                      .contains(query.toLowerCase()) ||
                  element.content!.toLowerCase().contains(query.toLowerCase());
            },
          ).toList();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: StaggeredGridView.countBuilder(
        itemCount: suggestList.length,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
        crossAxisCount: 2,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Get.to(DetailsPage(
                index: index,
              ));
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black38,
                    offset: Offset(10, 10),
                    blurRadius: 15,
                  )
                ],
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    suggestList[index].title!,
                    style: TextStyle(
                      fontSize: 21.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    suggestList[index].content!,
                    style: TextStyle(
                      fontSize: 17.sp,
                    ),
                    maxLines: 6,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(controller.notes[index].timeEdited!)
                ],
              ),
            ),
          );
        },
        staggeredTileBuilder: (index) => const StaggeredTile.fit(1),
      ),
    );
  }
}
