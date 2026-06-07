import 'package:asfasfasf/controller/notes_controller.dart';
import 'package:asfasfasf/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddNewNotePage extends StatelessWidget {
  final NotesController _controller = Get.find();

  AddNewNotePage({super.key});
  @override
  Widget build(BuildContext context) {
    _controller.titleController.text = '';
    _controller.contentController.text = '';
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Get.defaultDialog(
                confirmTextColor: Colors.black54,
                buttonColor: const Color(0xFFFF5C65),
                onConfirm: () {
                  Get.back();
                  _controller.addNote();
                  Get.back();
                },
                middleText: AppStrings.exitWithoutSavingMessage,
                textConfirm: AppStrings.save,
                textCancel: AppStrings.discard,
                onCancel: () {
                  Get.back();
                  Get.back();
                },
              );
            },
            icon: const Icon(Icons.arrow_back)),
        title: const Text(AppStrings.addNoteTitle),
      ),
      body: SingleChildScrollView(
        child: Container(
          // color: Colors.red,
          padding: EdgeInsets.only(top: 15.h, left: 15.w, right: 15.w),
          child: Column(
            // mainAxisSize: MainAxisSize.max,
            // mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              titleInput(),
              contentInput(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _controller.addNote();
        },
        child: const Icon(
          Icons.save,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget titleInput() {
    return TextField(
      controller: _controller.titleController,
      style: TextStyle(
        fontSize: 27.sp,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
          border: InputBorder.none,
          hintText: AppStrings.hintTitle,
          hintStyle: TextStyle(
            fontSize: 27.sp,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          )),
    );
  }

  Widget contentInput() {
    return TextField(
      style: TextStyle(fontSize: 22.sp),
      maxLines: null,
      controller: _controller.contentController,
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: AppStrings.hintContent,
        hintStyle: TextStyle(
          fontSize: 22.sp,
        ),
      ),
      keyboardType: TextInputType.multiline,
    );
  }
}
