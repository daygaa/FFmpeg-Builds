#!/bin/bash

# MyBoard (IMP-81) : ffmpeg réduit à ce dont MyBoard se sert.
# Lecture large (Q148 A) : tous les décodeurs, lecteurs de conteneurs, analyseurs et filtres de flux de ffmpeg.
# Écriture : seulement les encodeurs, formats de sortie et filtres que MyBoard utilise.
FF_CONFIGURE+=" --disable-everything --disable-network --disable-ffplay"
FF_CONFIGURE+=" --enable-decoders --enable-demuxers --enable-parsers --enable-bsfs"
FF_CONFIGURE+=" --enable-protocol=file,pipe,fd --enable-indev=lavfi"
FF_CONFIGURE+=" --enable-encoder=libx264,libx265,libvpx_vp8,libvpx_vp9,libaom_av1,libjxl"
FF_CONFIGURE+=" --enable-encoder=h264_nvenc,hevc_nvenc,av1_nvenc,h264_qsv,hevc_qsv,h264_amf,hevc_amf"
FF_CONFIGURE+=" --enable-encoder=mjpeg,png,aac,libopus,pcm_f32le,movtext,webvtt,wrapped_avframe,pcm_s16le"
FF_CONFIGURE+=" --enable-muxer=mp4,mov,tgp,matroska,webm,avi,flv,mpegts,avif,image2pipe,webvtt,pcm_f32le,null"
FF_CONFIGURE+=" --enable-filter=scale,format,split,overlay,drawbox,pad,alphaextract,alphamerge,setparams,aresample,color"
FF_CONFIGURE+=" --enable-filter=xstack,crop,transpose,hflip,vflip,rotate,trim,atrim,null,anull,aformat"
