import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/ui/common/app_colors.dart';

import 'add_notes_viewmodel.dart';

class AddNotesView extends StackedView<AddNotesViewModel> {
  const AddNotesView({super.key});

  @override
  Widget builder(BuildContext context, AddNotesViewModel viewModel, Widget? child) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: _buildAppBar(context, viewModel, isDark, size),
      body: SafeArea(
        child: Column(
          children: [
            _buildModeSelector(context, viewModel, isDark, size),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: size.height * 0.02),
                    _buildTitleField(context, viewModel, isDark, size),
                    SizedBox(height: size.height * 0.02),
                    if (viewModel.currentMode == NoteMode.ai)
                      _buildAISection(context, viewModel, isDark, size),
                    if (viewModel.currentMode == NoteMode.document)
                      _buildDocumentSection(context, viewModel, isDark, size),
                    SizedBox(height: size.height * 0.02),
                    _buildContentField(context, viewModel, isDark, size),
                    SizedBox(height: size.height * 0.02),
                    _buildColorPicker(context, viewModel, isDark, size),
                    SizedBox(height: size.height * 0.1),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildSaveButton(context, viewModel, isDark, size),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    AddNotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return AppBar(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_rounded,
          color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
        ),
        onPressed: viewModel.goBack,
      ),
      title: Text(
        'New Note',
        style: TextStyle(
          fontSize: size.width * 0.05,
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: Icon(
            Icons.more_vert_rounded,
            color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
          ),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildModeSelector(
    BuildContext context,
    AddNotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.05,
        vertical: size.height * 0.015,
      ),
      child: Row(
        children: [
          _buildModeChip(
            context, viewModel, isDark, size,
            mode: NoteMode.manual,
            icon: Icons.edit_note_rounded,
            label: 'Manual',
          ),
          SizedBox(width: size.width * 0.025),
          _buildModeChip(
            context, viewModel, isDark, size,
            mode: NoteMode.ai,
            icon: Icons.auto_awesome_rounded,
            label: 'AI Generate',
          ),
          SizedBox(width: size.width * 0.025),
          _buildModeChip(
            context, viewModel, isDark, size,
            mode: NoteMode.document,
            icon: Icons.upload_file_rounded,
            label: 'Upload',
          ),
        ],
      ),
    );
  }

  Widget _buildModeChip(
    BuildContext context,
    AddNotesViewModel viewModel,
    bool isDark,
    Size size, {
    required NoteMode mode,
    required IconData icon,
    required String label,
  }) {
    final isSelected = viewModel.currentMode == mode;
    return Expanded(
      child: GestureDetector(
        onTap: () => viewModel.setMode(mode),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: size.height * 0.012),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : isDark
                    ? AppColors.darkSurface
                    : AppColors.lightSurface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : isDark
                      ? AppColors.darkDivider
                      : AppColors.lightDivider,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: size.width * 0.04,
                color: isSelected
                    ? Colors.white
                    : isDark
                        ? AppColors.darkFaded
                        : AppColors.lightFaded,
              ),
              SizedBox(width: size.width * 0.015),
              Text(
                label,
                style: TextStyle(
                  fontSize: size.width * 0.03,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected
                      ? Colors.white
                      : isDark
                          ? AppColors.darkBody
                          : AppColors.lightBody,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitleField(
    BuildContext context,
    AddNotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return TextField(
      controller: viewModel.titleController,
      style: TextStyle(
        fontSize: size.width * 0.06,
        fontWeight: FontWeight.w700,
        color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
      ),
      decoration: InputDecoration(
        hintText: 'Note title...',
        hintStyle: TextStyle(
          fontSize: size.width * 0.06,
          fontWeight: FontWeight.w700,
          color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
        ),
        border: InputBorder.none,
      ),
    );
  }

  Widget _buildAISection(
    BuildContext context,
    AddNotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      padding: EdgeInsets.all(size.width * 0.04),
      decoration: BoxDecoration(
        color: Colors.purple.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.purple.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                color: Colors.purple,
                size: size.width * 0.05,
              ),
              SizedBox(width: size.width * 0.02),
              Text(
                'AI Assistant',
                style: TextStyle(
                  fontSize: size.width * 0.04,
                  fontWeight: FontWeight.w600,
                  color: Colors.purple,
                ),
              ),
            ],
          ),
          SizedBox(height: size.height * 0.015),
          TextField(
            controller: viewModel.aiPromptController,
            maxLines: 3,
            style: TextStyle(
              fontSize: size.width * 0.038,
              color: isDark ? AppColors.darkBody : AppColors.lightBody,
            ),
            decoration: InputDecoration(
              hintText: 'Describe what you want to write about...',
              hintStyle: TextStyle(
                fontSize: size.width * 0.038,
                color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
              ),
              filled: true,
              fillColor: isDark ? AppColors.darkSurface : AppColors.lightBackground,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: size.height * 0.015),
          GestureDetector(
            onTap: viewModel.isGenerating ? null : viewModel.generateWithAI,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: size.height * 0.015),
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: viewModel.isGenerating
                    ? SizedBox(
                        width: size.width * 0.05,
                        height: size.width * 0.05,
                        child: const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        'Generate with AI',
                        style: TextStyle(
                          fontSize: size.width * 0.038,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentSection(
    BuildContext context,
    AddNotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      padding: EdgeInsets.all(size.width * 0.04),
      decoration: BoxDecoration(
        color: Colors.teal.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.teal.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.upload_file_rounded,
                color: Colors.teal,
                size: size.width * 0.05,
              ),
              SizedBox(width: size.width * 0.02),
              Text(
                'Document Upload',
                style: TextStyle(
                  fontSize: size.width * 0.04,
                  fontWeight: FontWeight.w600,
                  color: Colors.teal,
                ),
              ),
            ],
          ),
          SizedBox(height: size.height * 0.015),
          if (viewModel.uploadedFileName != null) ...[
            Container(
              padding: EdgeInsets.all(size.width * 0.03),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.description_rounded,
                    color: Colors.teal,
                    size: size.width * 0.06,
                  ),
                  SizedBox(width: size.width * 0.03),
                  Expanded(
                    child: Text(
                      viewModel.uploadedFileName!,
                      style: TextStyle(
                        fontSize: size.width * 0.035,
                        color: isDark ? AppColors.darkBody : AppColors.lightBody,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: viewModel.clearDocument,
                    child: Icon(
                      Icons.close_rounded,
                      color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                      size: size.width * 0.05,
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            GestureDetector(
              onTap: viewModel.isProcessingDocument ? null : viewModel.uploadDocument,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: size.height * 0.04),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.teal.withOpacity(0.5),
                    style: BorderStyle.solid,
                  ),
                ),
                child: Column(
                  children: [
                    if (viewModel.isProcessingDocument)
                      SizedBox(
                        width: size.width * 0.08,
                        height: size.width * 0.08,
                        child: const CircularProgressIndicator(
                          color: Colors.teal,
                          strokeWidth: 2,
                        ),
                      )
                    else ...[
                      Icon(
                        Icons.cloud_upload_rounded,
                        color: Colors.teal,
                        size: size.width * 0.1,
                      ),
                      SizedBox(height: size.height * 0.01),
                      Text(
                        'Tap to upload document',
                        style: TextStyle(
                          fontSize: size.width * 0.035,
                          color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                        ),
                      ),
                      SizedBox(height: size.height * 0.005),
                      Text(
                        'PDF, DOC, TXT supported',
                        style: TextStyle(
                          fontSize: size.width * 0.03,
                          color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildContentField(
    BuildContext context,
    AddNotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      constraints: BoxConstraints(minHeight: size.height * 0.3),
      padding: EdgeInsets.all(size.width * 0.04),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
        ),
      ),
      child: TextField(
        controller: viewModel.contentController,
        maxLines: null,
        minLines: 10,
        style: TextStyle(
          fontSize: size.width * 0.04,
          color: isDark ? AppColors.darkBody : AppColors.lightBody,
          height: 1.6,
        ),
        decoration: InputDecoration(
          hintText: 'Start writing your note...',
          hintStyle: TextStyle(
            fontSize: size.width * 0.04,
            color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildColorPicker(
    BuildContext context,
    AddNotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Note Color',
          style: TextStyle(
            fontSize: size.width * 0.04,
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
          ),
        ),
        SizedBox(height: size.height * 0.015),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            viewModel.noteColors.length,
            (index) => GestureDetector(
              onTap: () => viewModel.selectColor(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: size.width * 0.1,
                height: size.width * 0.1,
                decoration: BoxDecoration(
                  color: viewModel.noteColors[index],
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: viewModel.selectedColorIndex == index
                        ? (isDark ? Colors.white : Colors.black)
                        : Colors.transparent,
                    width: 2,
                  ),
                  boxShadow: viewModel.selectedColorIndex == index
                      ? [
                          BoxShadow(
                            color: viewModel.noteColors[index].withOpacity(0.4),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: viewModel.selectedColorIndex == index
                    ? Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: size.width * 0.05,
                      )
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton(
    BuildContext context,
    AddNotesViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      width: size.width * 0.9,
      height: size.height * 0.065,
      child: ElevatedButton(
        onPressed: viewModel.canSave ? viewModel.saveNote : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: AppColors.primary.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: viewModel.isBusy
            ? SizedBox(
                width: size.width * 0.05,
                height: size.width * 0.05,
                child: const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.save_rounded,
                    color: Colors.white,
                    size: size.width * 0.05,
                  ),
                  SizedBox(width: size.width * 0.02),
                  Text(
                    'Save Note',
                    style: TextStyle(
                      fontSize: size.width * 0.042,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  @override
  AddNotesViewModel viewModelBuilder(BuildContext context) => AddNotesViewModel();
}
