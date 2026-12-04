// Generated Code Do Not Modify
// package javax.microedition.khronos.opengles

import "../../../../allbinary_java" for JObject, JException, JR
import "./GL" for GL

class GL11Ext is JObject {
    static GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES { 35742 }
    static GL_MATRIX_INDEX_ARRAY_OES { 34884 }
    static GL_MATRIX_INDEX_ARRAY_POINTER_OES { 34889 }
    static GL_MATRIX_INDEX_ARRAY_SIZE_OES { 34886 }
    static GL_MATRIX_INDEX_ARRAY_STRIDE_OES { 34888 }
    static GL_MATRIX_INDEX_ARRAY_TYPE_OES { 34887 }
    static GL_MATRIX_PALETTE_OES { 34880 }
    static GL_MAX_PALETTE_MATRICES_OES { 34882 }
    static GL_MAX_VERTEX_UNITS_OES { 34468 }
    static GL_TEXTURE_CROP_RECT_OES { 35741 }
    static GL_WEIGHT_ARRAY_BUFFER_BINDING_OES { 34974 }
    static GL_WEIGHT_ARRAY_OES { 34477 }
    static GL_WEIGHT_ARRAY_POINTER_OES { 34476 }
    static GL_WEIGHT_ARRAY_SIZE_OES { 34475 }
    static GL_WEIGHT_ARRAY_STRIDE_OES { 34474 }
    static GL_WEIGHT_ARRAY_TYPE_OES { 34473 }
    

    glTexParameterfv(target, pname, param, offset) {
        Fiber.abort(JR.exception("AbstractMethodError", "glTexParameterfv"))
    }
    

    glCurrentPaletteMatrixOES(matrixpaletteindex) {
        Fiber.abort(JR.exception("AbstractMethodError", "glCurrentPaletteMatrixOES"))
    }
    

    glDrawTexfOES(x, y, z, width, height) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexfOES"))
    }
    

    glDrawTexfvOES(coords, offset) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexfvOES"))
    }
    

    glDrawTexfvOES(coords) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexfvOES"))
    }
    

    glDrawTexiOES(x, y, z, width, height) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexiOES"))
    }
    

    glDrawTexivOES(coords, offset) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexivOES"))
    }
    

    glDrawTexivOES(coords) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexivOES"))
    }
    

    glDrawTexsOES(x, y, z, width, height) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexsOES"))
    }
    

    glDrawTexsvOES(coords, offset) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexsvOES"))
    }
    

    glDrawTexsvOES(coords) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexsvOES"))
    }
    

    glDrawTexxOES(x, y, z, width, height) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexxOES"))
    }
    

    glDrawTexxvOES(coords, offset) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexxvOES"))
    }
    

    glDrawTexxvOES(coords) {
        Fiber.abort(JR.exception("AbstractMethodError", "glDrawTexxvOES"))
    }
    

    glEnable(cap) {
        Fiber.abort(JR.exception("AbstractMethodError", "glEnable"))
    }
    

    glEnableClientState(array) {
        Fiber.abort(JR.exception("AbstractMethodError", "glEnableClientState"))
    }
    

    glLoadPaletteFromModelViewMatrixOES() {
        Fiber.abort(JR.exception("AbstractMethodError", "glLoadPaletteFromModelViewMatrixOES"))
    }
    

    glMatrixIndexPointerOES(jp1, jp2, jp3, jp4) {
        if ((jp1 is Num) && (jp2 is Num) && (jp3 is Num) && (jp4 is Num)) return this.glMatrixIndexPointerOES_jo2(jp1, jp2, jp3, jp4)
        return this.glMatrixIndexPointerOES_jo1(jp1, jp2, jp3, jp4)
    }

    glMatrixIndexPointerOES_jo1(size, type, stride, pointer) {
        Fiber.abort(JR.exception("AbstractMethodError", "glMatrixIndexPointerOES"))
    }
    

    glMatrixIndexPointerOES_jo2(size, type, stride, offset) {
        Fiber.abort(JR.exception("AbstractMethodError", "glMatrixIndexPointerOES"))
    }
    

    glWeightPointerOES(jp1, jp2, jp3, jp4) {
        if ((jp1 is Num) && (jp2 is Num) && (jp3 is Num) && (jp4 is Num)) return this.glWeightPointerOES_jo2(jp1, jp2, jp3, jp4)
        return this.glWeightPointerOES_jo1(jp1, jp2, jp3, jp4)
    }

    glWeightPointerOES_jo1(size, type, stride, pointer) {
        Fiber.abort(JR.exception("AbstractMethodError", "glWeightPointerOES"))
    }
    

    glWeightPointerOES_jo2(size, type, stride, offset) {
        Fiber.abort(JR.exception("AbstractMethodError", "glWeightPointerOES"))
    }
}

import "../../../../java/nio/Buffer" for Buffer
import "../../../../java/nio/FloatBuffer" for FloatBuffer
import "../../../../java/nio/IntBuffer" for IntBuffer
import "../../../../java/nio/ShortBuffer" for ShortBuffer

