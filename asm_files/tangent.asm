INCLUDE Irvine32.inc
            
.data
tan0 REAL4 0.0
tan1 REAL4 0.017
tan2 REAL4 0.035
tan3 REAL4 0.052
tan4 REAL4 0.07
tan5 REAL4 0.087
tan6 REAL4 0.105
tan7 REAL4 0.123
tan8 REAL4 0.141
tan9 REAL4 0.158
tan10 REAL4 0.176
tan11 REAL4 0.194
tan12 REAL4 0.213
tan13 REAL4 0.231
tan14 REAL4 0.249
tan15 REAL4 0.268
tan16 REAL4 0.287
tan17 REAL4 0.306
tan18 REAL4 0.325
tan19 REAL4 0.344
tan20 REAL4 0.364
tan21 REAL4 0.384
tan22 REAL4 0.404
tan23 REAL4 0.424
tan24 REAL4 0.445
tan25 REAL4 0.466
tan26 REAL4 0.488
tan27 REAL4 0.51
tan28 REAL4 0.532
tan29 REAL4 0.554
tan30 REAL4 0.577
tan31 REAL4 0.601
tan32 REAL4 0.625
tan33 REAL4 0.649
tan34 REAL4 0.675
tan35 REAL4 0.7
tan36 REAL4 0.727
tan37 REAL4 0.754
tan38 REAL4 0.781
tan39 REAL4 0.81
tan40 REAL4 0.839
tan41 REAL4 0.869
tan42 REAL4 0.9
tan43 REAL4 0.933
tan44 REAL4 0.966
tan45 REAL4 1.0
tan46 REAL4 1.036
tan47 REAL4 1.072
tan48 REAL4 1.111
tan49 REAL4 1.15
tan50 REAL4 1.192
tan51 REAL4 1.235
tan52 REAL4 1.28
tan53 REAL4 1.327
tan54 REAL4 1.376
tan55 REAL4 1.428
tan56 REAL4 1.483
tan57 REAL4 1.54
tan58 REAL4 1.6
tan59 REAL4 1.664
tan60 REAL4 1.732
tan61 REAL4 1.804
tan62 REAL4 1.881
tan63 REAL4 1.963
tan64 REAL4 2.05
tan65 REAL4 2.145
tan66 REAL4 2.246
tan67 REAL4 2.356
tan68 REAL4 2.475
tan69 REAL4 2.605
tan70 REAL4 2.747
tan71 REAL4 2.904
tan72 REAL4 3.078
tan73 REAL4 3.271
tan74 REAL4 3.487
tan75 REAL4 3.732
tan76 REAL4 4.011
tan77 REAL4 4.331
tan78 REAL4 4.705
tan79 REAL4 5.145
tan80 REAL4 5.671
tan81 REAL4 6.314
tan82 REAL4 7.115
tan83 REAL4 8.144
tan84 REAL4 9.514
tan85 REAL4 11.43
tan86 REAL4 14.301
tan87 REAL4 19.081
tan88 REAL4 28.636
tan89 REAL4 57.29
tan90 REAL4 1000.0
.code


; this function takes a paremeter (degree)
; and put the tangent value into FPU stack(0)
GetTan PROC,
	a:WORD

.IF a == 0 || a == 180 || a == 360
    fld tan0
.ENDIF
.IF a == 1 || a == 181
    fld tan1
.ENDIF
.IF a == 2 || a == 182
    fld tan2
.ENDIF
.IF a == 3 || a == 183
    fld tan3
.ENDIF
.IF a == 4 || a == 184
    fld tan4
.ENDIF
.IF a == 5 || a == 185
    fld tan5
.ENDIF
.IF a == 6 || a == 186
    fld tan6
.ENDIF
.IF a == 7 || a == 187
    fld tan7
.ENDIF
.IF a == 8 || a == 188
    fld tan8
.ENDIF
.IF a == 9 || a == 189
    fld tan9
.ENDIF
.IF a == 10 || a == 190
    fld tan10
.ENDIF
.IF a == 11 || a == 191
    fld tan11
.ENDIF
.IF a == 12 || a == 192
    fld tan12
.ENDIF
.IF a == 13 || a == 193
    fld tan13
.ENDIF
.IF a == 14 || a == 194
    fld tan14
.ENDIF
.IF a == 15 || a == 195
    fld tan15
.ENDIF
.IF a == 16 || a == 196
    fld tan16
.ENDIF
.IF a == 17 || a == 197
    fld tan17
.ENDIF
.IF a == 18 || a == 198
    fld tan18
.ENDIF
.IF a == 19 || a == 199
    fld tan19
.ENDIF
.IF a == 20 || a == 200
    fld tan20
.ENDIF
.IF a == 21 || a == 201
    fld tan21
.ENDIF
.IF a == 22 || a == 202
    fld tan22
.ENDIF
.IF a == 23 || a == 203
    fld tan23
.ENDIF
.IF a == 24 || a == 204
    fld tan24
.ENDIF
.IF a == 25 || a == 205
    fld tan25
.ENDIF
.IF a == 26 || a == 206
    fld tan26
.ENDIF
.IF a == 27 || a == 207
    fld tan27
.ENDIF
.IF a == 28 || a == 208
    fld tan28
.ENDIF
.IF a == 29 || a == 209
    fld tan29
.ENDIF
.IF a == 30 || a == 210
    fld tan30
.ENDIF
.IF a == 31 || a == 211
    fld tan31
.ENDIF
.IF a == 32 || a == 212
    fld tan32
.ENDIF
.IF a == 33 || a == 213
    fld tan33
.ENDIF
.IF a == 34 || a == 214
    fld tan34
.ENDIF
.IF a == 35 || a == 215
    fld tan35
.ENDIF
.IF a == 36 || a == 216
    fld tan36
.ENDIF
.IF a == 37 || a == 217
    fld tan37
.ENDIF
.IF a == 38 || a == 218
    fld tan38
.ENDIF
.IF a == 39 || a == 219
    fld tan39
.ENDIF
.IF a == 40 || a == 220
    fld tan40
.ENDIF
.IF a == 41 || a == 221
    fld tan41
.ENDIF
.IF a == 42 || a == 222
    fld tan42
.ENDIF
.IF a == 43 || a == 223
    fld tan43
.ENDIF
.IF a == 44 || a == 224
    fld tan44
.ENDIF
.IF a == 45 || a == 225
    fld tan45
.ENDIF
.IF a == 46 || a == 226
    fld tan46
.ENDIF
.IF a == 47 || a == 227
    fld tan47
.ENDIF
.IF a == 48 || a == 228
    fld tan48
.ENDIF
.IF a == 49 || a == 229
    fld tan49
.ENDIF
.IF a == 50 || a == 230
    fld tan50
.ENDIF
.IF a == 51 || a == 231
    fld tan51
.ENDIF
.IF a == 52 || a == 232
    fld tan52
.ENDIF
.IF a == 53 || a == 233
    fld tan53
.ENDIF
.IF a == 54 || a == 234
    fld tan54
.ENDIF
.IF a == 55 || a == 235
    fld tan55
.ENDIF
.IF a == 56 || a == 236
    fld tan56
.ENDIF
.IF a == 57 || a == 237
    fld tan57
.ENDIF
.IF a == 58 || a == 238
    fld tan58
.ENDIF
.IF a == 59 || a == 239
    fld tan59
.ENDIF
.IF a == 60 || a == 240
    fld tan60
.ENDIF
.IF a == 61 || a == 241
    fld tan61
.ENDIF
.IF a == 62 || a == 242
    fld tan62
.ENDIF
.IF a == 63 || a == 243
    fld tan63
.ENDIF
.IF a == 64 || a == 244
    fld tan64
.ENDIF
.IF a == 65 || a == 245
    fld tan65
.ENDIF
.IF a == 66 || a == 246
    fld tan66
.ENDIF
.IF a == 67 || a == 247
    fld tan67
.ENDIF
.IF a == 68 || a == 248
    fld tan68
.ENDIF
.IF a == 69 || a == 249
    fld tan69
.ENDIF
.IF a == 70 || a == 250
    fld tan70
.ENDIF
.IF a == 71 || a == 251
    fld tan71
.ENDIF
.IF a == 72 || a == 252
    fld tan72
.ENDIF
.IF a == 73 || a == 253
    fld tan73
.ENDIF
.IF a == 74 || a == 254
    fld tan74
.ENDIF
.IF a == 75 || a == 255
    fld tan75
.ENDIF
.IF a == 76 || a == 256
    fld tan76
.ENDIF
.IF a == 77 || a == 257
    fld tan77
.ENDIF
.IF a == 78 || a == 258
    fld tan78
.ENDIF
.IF a == 79 || a == 259
    fld tan79
.ENDIF
.IF a == 80 || a == 260
    fld tan80
.ENDIF
.IF a == 81 || a == 261
    fld tan81
.ENDIF
.IF a == 82 || a == 262
    fld tan82
.ENDIF
.IF a == 83 || a == 263
    fld tan83
.ENDIF
.IF a == 84 || a == 264
    fld tan84
.ENDIF
.IF a == 85 || a == 265
    fld tan85
.ENDIF
.IF a == 86 || a == 266
    fld tan86
.ENDIF
.IF a == 87 || a == 267
    fld tan87
.ENDIF
.IF a == 88 || a == 268
    fld tan88
.ENDIF
.IF a == 89 || a == 269
    fld tan89
.ENDIF
.IF a == 90 || a == 270
    fld tan90
.ENDIF
.IF a == 91 || a == 271
    fld tan89
    fchs
.ENDIF
.IF a == 92 || a == 272
    fld tan88
    fchs
.ENDIF
.IF a == 93 || a == 273
    fld tan87
    fchs
.ENDIF
.IF a == 94 || a == 274
    fld tan86
    fchs
.ENDIF
.IF a == 95 || a == 275
    fld tan85
    fchs
.ENDIF
.IF a == 96 || a == 276
    fld tan84
    fchs
.ENDIF
.IF a == 97 || a == 277
    fld tan83
    fchs
.ENDIF
.IF a == 98 || a == 278
    fld tan82
    fchs
.ENDIF
.IF a == 99 || a == 279
    fld tan81
    fchs
.ENDIF
.IF a == 100 || a == 280
    fld tan80
    fchs
.ENDIF
.IF a == 101 || a == 281
    fld tan79
    fchs
.ENDIF
.IF a == 102 || a == 282
    fld tan78
    fchs
.ENDIF
.IF a == 103 || a == 283
    fld tan77
    fchs
.ENDIF
.IF a == 104 || a == 284
    fld tan76
    fchs
.ENDIF
.IF a == 105 || a == 285
    fld tan75
    fchs
.ENDIF
.IF a == 106 || a == 286
    fld tan74
    fchs
.ENDIF
.IF a == 107 || a == 287
    fld tan73
    fchs
.ENDIF
.IF a == 108 || a == 288
    fld tan72
    fchs
.ENDIF
.IF a == 109 || a == 289
    fld tan71
    fchs
.ENDIF
.IF a == 110 || a == 290
    fld tan70
    fchs
.ENDIF
.IF a == 111 || a == 291
    fld tan69
    fchs
.ENDIF
.IF a == 112 || a == 292
    fld tan68
    fchs
.ENDIF
.IF a == 113 || a == 293
    fld tan67
    fchs
.ENDIF
.IF a == 114 || a == 294
    fld tan66
    fchs
.ENDIF
.IF a == 115 || a == 295
    fld tan65
    fchs
.ENDIF
.IF a == 116 || a == 296
    fld tan64
    fchs
.ENDIF
.IF a == 117 || a == 297
    fld tan63
    fchs
.ENDIF
.IF a == 118 || a == 298
    fld tan62
    fchs
.ENDIF
.IF a == 119 || a == 299
    fld tan61
    fchs
.ENDIF
.IF a == 120 || a == 300
    fld tan60
    fchs
.ENDIF
.IF a == 121 || a == 301
    fld tan59
    fchs
.ENDIF
.IF a == 122 || a == 302
    fld tan58
    fchs
.ENDIF
.IF a == 123 || a == 303
    fld tan57
    fchs
.ENDIF
.IF a == 124 || a == 304
    fld tan56
    fchs
.ENDIF
.IF a == 125 || a == 305
    fld tan55
    fchs
.ENDIF
.IF a == 126 || a == 306
    fld tan54
    fchs
.ENDIF
.IF a == 127 || a == 307
    fld tan53
    fchs
.ENDIF
.IF a == 128 || a == 308
    fld tan52
    fchs
.ENDIF
.IF a == 129 || a == 309
    fld tan51
    fchs
.ENDIF
.IF a == 130 || a == 310
    fld tan50
    fchs
.ENDIF
.IF a == 131 || a == 311
    fld tan49
    fchs
.ENDIF
.IF a == 132 || a == 312
    fld tan48
    fchs
.ENDIF
.IF a == 133 || a == 313
    fld tan47
    fchs
.ENDIF
.IF a == 134 || a == 314
    fld tan46
    fchs
.ENDIF
.IF a == 135 || a == 315
    fld tan45
    fchs
.ENDIF
.IF a == 136 || a == 316
    fld tan44
    fchs
.ENDIF
.IF a == 137 || a == 317
    fld tan43
    fchs
.ENDIF
.IF a == 138 || a == 318
    fld tan42
    fchs
.ENDIF
.IF a == 139 || a == 319
    fld tan41
    fchs
.ENDIF
.IF a == 140 || a == 320
    fld tan40
    fchs
.ENDIF
.IF a == 141 || a == 321
    fld tan39
    fchs
.ENDIF
.IF a == 142 || a == 322
    fld tan38
    fchs
.ENDIF
.IF a == 143 || a == 323
    fld tan37
    fchs
.ENDIF
.IF a == 144 || a == 324
    fld tan36
    fchs
.ENDIF
.IF a == 145 || a == 325
    fld tan35
    fchs
.ENDIF
.IF a == 146 || a == 326
    fld tan34
    fchs
.ENDIF
.IF a == 147 || a == 327
    fld tan33
    fchs
.ENDIF
.IF a == 148 || a == 328
    fld tan32
    fchs
.ENDIF
.IF a == 149 || a == 329
    fld tan31
    fchs
.ENDIF
.IF a == 150 || a == 330
    fld tan30
    fchs
.ENDIF
.IF a == 151 || a == 331
    fld tan29
    fchs
.ENDIF
.IF a == 152 || a == 332
    fld tan28
    fchs
.ENDIF
.IF a == 153 || a == 333
    fld tan27
    fchs
.ENDIF
.IF a == 154 || a == 334
    fld tan26
    fchs
.ENDIF
.IF a == 155 || a == 335
    fld tan25
    fchs
.ENDIF
.IF a == 156 || a == 336
    fld tan24
    fchs
.ENDIF
.IF a == 157 || a == 337
    fld tan23
    fchs
.ENDIF
.IF a == 158 || a == 338
    fld tan22
    fchs
.ENDIF
.IF a == 159 || a == 339
    fld tan21
    fchs
.ENDIF
.IF a == 160 || a == 340
    fld tan20
    fchs
.ENDIF
.IF a == 161 || a == 341
    fld tan19
    fchs
.ENDIF
.IF a == 162 || a == 342
    fld tan18
    fchs
.ENDIF
.IF a == 163 || a == 343
    fld tan17
    fchs
.ENDIF
.IF a == 164 || a == 344
    fld tan16
    fchs
.ENDIF
.IF a == 165 || a == 345
    fld tan15
    fchs
.ENDIF
.IF a == 166 || a == 346
    fld tan14
    fchs
.ENDIF
.IF a == 167 || a == 347
    fld tan13
    fchs
.ENDIF
.IF a == 168 || a == 348
    fld tan12
    fchs
.ENDIF
.IF a == 169 || a == 349
    fld tan11
    fchs
.ENDIF
.IF a == 170 || a == 350
    fld tan10
    fchs
.ENDIF
.IF a == 171 || a == 351
    fld tan9
    fchs
.ENDIF
.IF a == 172 || a == 352
    fld tan8
    fchs
.ENDIF
.IF a == 173 || a == 353
    fld tan7
    fchs
.ENDIF
.IF a == 174 || a == 354
    fld tan6
    fchs
.ENDIF
.IF a == 175 || a == 355
    fld tan5
    fchs
.ENDIF
.IF a == 176 || a == 356
    fld tan4
    fchs
.ENDIF
.IF a == 177 || a == 357
    fld tan3
    fchs
.ENDIF
.IF a == 178 || a == 358
    fld tan2
    fchs
.ENDIF
.IF a == 179 || a == 359
    fld tan1
    fchs
.ENDIF
	ret
GetTan ENDP
END