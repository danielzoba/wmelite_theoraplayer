LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := theoraplayer

LOCAL_SHARED_LIBRARIES := ogg vorbisidec theora

LOCAL_CFLAGS += \
-DTHEORAPLAYER_EXPORTS -D_YUV_LIBYUV -D_USE_THEORA -D_USE_TREMOR \
-Wno-shift-negative-value 	-D_ANDROID -D_LIB \
-DAPP_UNIFIED_HEADERS -fstack-protector -fstrict-aliasing \
-fomit-frame-pointer -fintegrated-as -no-canonical-prefixes \
-Wall -Wno-parentheses -Wno-overloaded-virtual -Wstrict-overflow=0 \
-fexceptions -frtti

LOCAL_C_INCLUDES += \
		$(LOCAL_PATH)/include/theoraplayer/       \
		$(LOCAL_PATH)/src/formats/                \
		$(LOCAL_PATH)/src/                        \
		$(LOCAL_PATH)/src/YUV/                    \
		$(LOCAL_PATH)/src/YUV/C/                  \
		$(LOCAL_PATH)/src/YUV/libyuv/             \
		$(LOCAL_PATH)/src/YUV/libyuv/include/     \
		$(LOCAL_PATH)/src/YUV/android/            \
		$(LOCAL_PATH)/../libogg/include           \
		$(LOCAL_PATH)/../libvorbisidec            \
		$(LOCAL_PATH)/../libtheora/include

		
LOCAL_SRC_FILES += \
        $(LOCAL_PATH)/src/Mutex.cpp   \
        $(LOCAL_PATH)/src/FileDataSource.cpp   \
        $(LOCAL_PATH)/src/Thread.cpp   \
        $(LOCAL_PATH)/src/DataSource.cpp   \
        $(LOCAL_PATH)/src/formats/Theora/VideoClip_Theora.cpp   \
        $(LOCAL_PATH)/src/VideoClip.cpp   \
        $(LOCAL_PATH)/src/Exception.cpp   \
        $(LOCAL_PATH)/src/Timer.cpp   \
        $(LOCAL_PATH)/src/WorkerThread.cpp   \
        $(LOCAL_PATH)/src/Manager.cpp   \
        $(LOCAL_PATH)/src/YUV/yuv_util.c   \
        $(LOCAL_PATH)/src/YUV/android/cpu-features.c   \
        $(LOCAL_PATH)/src/YUV/libyuv/yuv_libyuv.c   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_common.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_any.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/convert_jpeg.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/compare_win.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_dspr2.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/cpu_id.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_win.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/mjpeg_decoder.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_neon.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_neon64.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_posix.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/compare.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_neon64.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/convert_from_argb.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/planar_functions.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_msa.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/convert_argb.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_dspr2.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_mips.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_mips.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_common.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_any.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_gcc.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/convert.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/convert_from.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_common.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_mips.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_any.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/convert_to_argb.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/compare_neon.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_win.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_msa.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_neon64.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/mjpeg_validate.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_win.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/compare_common.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_msa.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_neon.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_neon.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/video_common.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/convert_to_i420.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/row_gcc.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_dspr2.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/rotate_argb.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/compare_gcc.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/compare_neon64.cc   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_argb.cc   \
        $(LOCAL_PATH)/src/YUV/C/yuv420_yuv_c.c   \
        $(LOCAL_PATH)/src/YUV/C/yuv420_rgb_c.c   \
        $(LOCAL_PATH)/src/YUV/C/yuv420_grey_c.c   \
        $(LOCAL_PATH)/src/AudioInterfaceFactory.cpp   \
        $(LOCAL_PATH)/src/FrameQueue.cpp   \
        $(LOCAL_PATH)/src/theoraplayer.cpp   \
        $(LOCAL_PATH)/src/AudioInterface.cpp   \
        $(LOCAL_PATH)/src/VideoFrame.cpp   \
        $(LOCAL_PATH)/src/MemoryDataSource.cpp   \
        $(LOCAL_PATH)/src/Utility.cpp   \
        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_gcc.cc   \
        $(LOCAL_PATH)/src/AudioPacketQueue.cpp

#        $(LOCAL_PATH)/src/YUV/libyuv/src/scale_posix.cc   \
#        $(LOCAL_PATH)/src/YUV/libyuv/src/compare_posix.cc   \


ifeq ($(TARGET_ARCH_ABI),armeabi-v7a)

LOCAL_CFLAGS += -DLIBYUV_NEON -D__ARM_NEON__ -mfpu=neon
        
endif

ifeq ($(TARGET_ARCH_ABI),x86)

LOCAL_CFLAGS += -D__SSE2__

endif

ifeq ($(TARGET_ARCH_ABI),x86_64)

LOCAL_CFLAGS += -D__SSE2__

endif

include $(BUILD_SHARED_LIBRARY)
