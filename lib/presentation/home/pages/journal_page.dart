import 'dart:async';
import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_absensi_app/presentation/home/pages/main_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../core/components/custom_date_picker.dart';
import '../../../core/components/custom_time_picker.dart';
import '../../../core/core.dart';

class JournalPage extends StatefulWidget {
  const JournalPage({super.key});

  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  String? imagePath;
  late final TextEditingController dateController;
  late final TextEditingController timeController;
  late final TextEditingController descriptionController;

  @override
  void initState() {
    dateController = TextEditingController();
    timeController = TextEditingController();
    descriptionController = TextEditingController();
    super.initState();
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    setState(() {
      if (pickedFile != null) {
        imagePath = pickedFile.path;
      } else {
        debugPrint('No file selected.');
      }
    });
  }


  String formatDate(DateTime date) {
    // Gunakan DateFormat untuk mengatur format tanggal
    final dateFormatter = DateFormat('yyyy-MM-dd');
    // Kembalikan tanggal dalam format yang dinginkan
    return dateFormatter.format(date);
  }
  

  String formatTime(DateTime time) {
    // Gunakan DateFormat untuk mengatur format tanggal
    final timeFormatter = DateFormat('HH:mm:ss');
    // Kembalikan tanggal dalam format yang dinginkan
    return timeFormatter.format(time);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/bg_color.png"),
              fit: BoxFit.fill,
              )
          ),
        ),
        Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: const Text("Jurnal"),
            
          ),
          backgroundColor: Colors.transparent,
          body: ListView(
            padding: const EdgeInsets.all(18.0),
            children: [
              CustomDatePicker(
                label: 'Tanggal',
                onDateSelected: (selectedDate) =>
                    dateController.text = formatDate(selectedDate).toString(),
              ),
              const SpaceHeight(16.0),
              CustomTimePicker(
                label: 'Jam',
                onTimeSelected: (selectedTime) {
                     String formattedTime = '${selectedTime.hour}:${selectedTime.minute.toString().padLeft(2, '0')}';
                     timeController.text = formattedTime;
                },
              ),
              const SpaceHeight(16.0),
              CustomTextField(
                controller: descriptionController,
                label: 'Deskripsi',
                maxLines: 5,
              ),
              const SpaceHeight(26.0),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 0.0),
                child: GestureDetector(
                  onTap: _pickImage,
                  child: imagePath == null
                      ? DottedBorder(
                          borderType: BorderType.RRect,
                          color: Colors.grey,
                          radius: const Radius.circular(18.0),
                          dashPattern: const [8, 5],
                          child: Center(
                            child: SizedBox(
                              height: 200.0,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Assets.icons.image.svg(),
                                  const SpaceHeight(18.0),
                                  const Text('Lampiran'),
                                ],
                              ),
                            ),
                          ),
                        )
                      : ClipRRect(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(18.0),
                          ),
                          child: Image.file(
                            File(imagePath!),
                            // height: 120.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),
              const SpaceHeight(65.0),
              Button.filled(
                        onPressed: () {
                        },
                        label: 'Kirm Jurnal',
                      ),
              // BlocConsumer<AddJournalBloc, AddJournalState>(
              //   listener: (context, state) {
              //     state.maybeWhen(
              //       orElse: () {},
              //       error: (message) {
              //         ScaffoldMessenger.of(context).showSnackBar(
              //           SnackBar(
              //             content: Text(message),
              //             backgroundColor: AppColors.red,
              //           ),
              //         );
              //       },
              //       success: () {
              //         dateController.clear();
              //         reasonController.clear();
              //         setState(() {
              //           imagePath = null;
              //         });
              //         ScaffoldMessenger.of(context).showSnackBar(
              //           const SnackBar(
              //             content: Text('Submit Izin success'),
              //             backgroundColor: AppColors.primary,
              //           ),
              //         );
              //         context.pushReplacement(const MainPage());
              //       },
              //     );
              //   },
              //   builder: (context, state) {
              //     return state.maybeWhen(
              //       orElse: () {
              //         return Button.filled(
              //           onPressed: () {
              //             final image =
              //                 imagePath != null ? XFile(imagePath!) : null;
              //             context.read<AddJournalBloc>().add(
              //                   AddJournalEvent.addJournal(
              //                       date: dateController.text,
              //                       reason: reasonController.text,
              //                       image: image!),
              //                 );
              //           },
              //           label: 'Kirm Permintaan',
              //         );
              //       },
              //       loading: () => const Center(
              //         child: CircularProgressIndicator(),
              //       ),
              //     );
              //   },
              // ),
            ],
          ),
        ),
      ],
    );
  }
}
