import 'package:asfasfasf/controller/notes_controller.dart';
import 'package:asfasfasf/constants/app_strings.dart';
import 'package:asfasfasf/views/add_new_note_page.dart';
import 'package:asfasfasf/views/details_page.dart';
import 'package:asfasfasf/views/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:staggered_grid_view_flutter/widgets/staggered_grid_view.dart';
import 'package:staggered_grid_view_flutter/widgets/staggered_tile.dart';

class HomePage extends StatelessWidget {
  final NotesController _controller = Get.put(NotesController());

  HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotesController>(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(AppStrings.homeTitle),
            actions: [
              IconButton(
                  onPressed: () {
                    showSearch(context: context, delegate: SearchBarDddd());
                  },
                  icon: const Icon(Icons.search)),
              popUpMenu(controller: _controller)
            ],
          ),
          body: _controller.notes.isEmpty
              ? const LoadingView()
              : NoteView(controller: _controller),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Get.to(() => AddNewNotePage());
            },
            child: const Icon(
              Icons.add,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}

class popUpMenu extends StatelessWidget {
  const popUpMenu({
    super.key,
    required NotesController controller,
  }) : _controller = controller;

  final NotesController _controller;

  @override
  Widget build(BuildContext context) {
    List<PopupMenuItem<String>> dropDown = [AppStrings.deleteAll].map(
      (e) {
        return PopupMenuItem(
          value: e,
          child: Text(e),
        );
      },
    ).toList();
    return PopupMenuButton(
      itemBuilder: (context) => dropDown,
      onSelected: (value) {
        switch (value) {
          case AppStrings.deleteAll:
            Get.defaultDialog(
              textConfirm: AppStrings.deleteAll,
              confirmTextColor: Colors.black54,
              buttonColor: const Color(0xFFFF5C65),
              onConfirm: () {
                _controller.deleteAllNotes();
                Get.back();
              },
              middleText: AppStrings.confirmDeleteAllMessage,
              onCancel: () => Get.back(),
            );
            break;
        }
      },
    );
  }
}

class NoteView extends StatelessWidget {
  const NoteView({
    super.key,
    required NotesController controller,
  }) : _controller = controller;

  final NotesController _controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: StaggeredGridView.countBuilder(
        crossAxisCount: 2,
        itemCount: _controller.notes.length,
        crossAxisSpacing: 15.0,
        mainAxisSpacing: 20.0,
        staggeredTileBuilder: (index) => const StaggeredTile.fit(1),
        itemBuilder: (context, index) {
          return GestureDetector(
            onLongPress: () => Get.defaultDialog(
              confirmTextColor: Colors.black54,
              buttonColor: const Color(0xFFFF5C65),
              onConfirm: () {
                _controller.deleteNote(_controller.notes[index].id!);
                Get.back();
              },
              middleText: AppStrings.confirmDeleteNoteMessage,
              onCancel: () => Get.back(),
            ),
            onTap: () => Get.to(() => DetailsPage(
                  index: index,
                )),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    //todo add note(title) from index
                    _controller.notes[index].title!,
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
                    //todo add note(content) from index
                    _controller.notes[index].content!,
                    style: TextStyle(
                      fontSize: 17.sp,
                    ),
                    maxLines: 6,
                    // overflow: TextOverflow.visible,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    //todo add note(date time) from index
                    _controller.notes[index].timeEdited!,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/sus.jpg'),
        SizedBox(
          height: 50.h,
        ),
        Text(
          AppStrings.noNotesYet,
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
