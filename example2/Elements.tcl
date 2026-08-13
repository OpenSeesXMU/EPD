# --- 单位已转换为 (kN, m, s, 吨) ---
# --- 节点号已更新为从 8601 开始 ---
# --- 单元号已更新为从 7350 开始 ---

# Element "Column": eleTag NodeI NodeJ numIntgrPts secTag GeoTranTag
# Element "Beam":   eleTag NodeI NodeJ numIntgrPts secTag GeoTranTag -mass massDens
# 注意：原代码中梁使用了-mass选项，但dispBeamColumn的质量通常通过密度定义或节点质量添加。
# 保留了-mass选项，但请确认这是否符合您的意图。如果质量已在节点处添加，梁单元的-mass可能需要移除。

# 定义坐标转换
geomTransf Linear 1 0 1 0; # 柱 (Z 轴是弦线)
geomTransf Linear 2 0 0 1; # X 向梁 (Y 轴是局部 y) - 假设Y轴指向上方
geomTransf Linear 3 1 0 0; # Y 向梁 (Z 轴是局部 y) - 假设Z轴指向上方，校正方向使局部y轴与全局Z对齐

# --- 梁 (单元号 7350 开始) ---

# 一层梁 (原 Nodes 7837-7852 -> 新 Nodes 8617-8632) (原 Ele 6502-6525 -> 新 Ele 7350-7373)
element dispBeamColumn 7350 8617 8618 5 34 2      -mass  0.5 
element dispBeamColumn 7351 8618 8619 5 34 2      -mass  0.5 
element dispBeamColumn 7352 8619 8620 5 34 2      -mass  0.5 
element dispBeamColumn 7353 8621 8622 5 34 2      -mass  0.5 
element dispBeamColumn 7354 8622 8623 5 34 2      -mass  0.5 
element dispBeamColumn 7355 8623 8624 5 34 2      -mass  0.5 
element dispBeamColumn 7356 8625 8626 5 34 2      -mass  0.5 
element dispBeamColumn 7357 8626 8627 5 34 2      -mass  0.5 
element dispBeamColumn 7358 8627 8628 5 34 2      -mass  0.5 
element dispBeamColumn 7359 8629 8630 5 34 2     -mass  0.5 
element dispBeamColumn 7360 8630 8631 5 34 2     -mass  0.5 
element dispBeamColumn 7361 8631 8632 5 34 2     -mass  0.5 
element dispBeamColumn 7362 8617 8621 5 33 3     -mass  0.5 
element dispBeamColumn 7363 8621 8625 5 33 3     -mass  0.5 
element dispBeamColumn 7364 8625 8629 5 33 3     -mass  0.5 
element dispBeamColumn 7365 8618 8622 5 33 3     -mass  0.5 
element dispBeamColumn 7366 8622 8626 5 33 3     -mass  0.5 
element dispBeamColumn 7367 8626 8630 5 33 3     -mass  0.5 
element dispBeamColumn 7368 8619 8623 5 33 3     -mass  0.5 
element dispBeamColumn 7369 8623 8627 5 33 3     -mass  0.5 
element dispBeamColumn 7370 8627 8631 5 33 3     -mass  0.5 
element dispBeamColumn 7371 8620 8624 5 33 3     -mass  0.5 
element dispBeamColumn 7372 8624 8628 5 33 3     -mass  0.5 
element dispBeamColumn 7373 8628 8632 5 33 3     -mass  0.5 

# 二层梁 (原 Nodes 7853-7868 -> 新 Nodes 8633-8648) (原 Ele 6526-6549 -> 新 Ele 7374-7397)
element dispBeamColumn 7374 8633 8634 5 36 2     -mass  0.5
element dispBeamColumn 7375 8634 8635 5 36 2     -mass  0.5
element dispBeamColumn 7376 8635 8636 5 36 2     -mass  0.5
element dispBeamColumn 7377 8637 8638 5 36 2     -mass  0.5
element dispBeamColumn 7378 8638 8639 5 36 2     -mass  0.5
element dispBeamColumn 7379 8639 8640 5 36 2     -mass  0.5
element dispBeamColumn 7380 8641 8642 5 36 2     -mass  0.5
element dispBeamColumn 7381 8642 8643 5 36 2     -mass  0.5
element dispBeamColumn 7382 8643 8644 5 36 2     -mass  0.5
element dispBeamColumn 7383 8645 8646 5 36 2     -mass  0.5
element dispBeamColumn 7384 8646 8647 5 36 2     -mass  0.5
element dispBeamColumn 7385 8647 8648 5 36 2     -mass  0.5
element dispBeamColumn 7386 8633 8637 5 35 3     -mass  0.5
element dispBeamColumn 7387 8637 8641 5 35 3     -mass  0.5
element dispBeamColumn 7388 8641 8645 5 35 3     -mass  0.5
element dispBeamColumn 7389 8634 8638 5 35 3     -mass  0.5
element dispBeamColumn 7390 8638 8642 5 35 3     -mass  0.5
element dispBeamColumn 7391 8642 8646 5 35 3     -mass  0.5
element dispBeamColumn 7392 8635 8639 5 35 3     -mass  0.5
element dispBeamColumn 7393 8639 8643 5 35 3     -mass  0.5
element dispBeamColumn 7394 8643 8647 5 35 3     -mass  0.5
element dispBeamColumn 7395 8636 8640 5 35 3     -mass  0.5
element dispBeamColumn 7396 8640 8644 5 35 3     -mass  0.5
element dispBeamColumn 7397 8644 8648 5 35 3     -mass  0.5
					   
# 三层梁 (原 Nodes 7869-7884 -> 新 Nodes 8649-8664) (原 Ele 6550-6573 -> 新 Ele 7398-7421)
element dispBeamColumn 7398 8649 8650 5 37 2     -mass  0.5 
element dispBeamColumn 7399 8650 8651 5 37 2     -mass  0.5 
element dispBeamColumn 7400 8651 8652 5 37 2     -mass  0.5 
element dispBeamColumn 7401 8653 8654 5 37 2     -mass  0.5 
element dispBeamColumn 7402 8654 8655 5 37 2     -mass  0.5 
element dispBeamColumn 7403 8655 8656 5 37 2     -mass  0.5 
element dispBeamColumn 7404 8657 8658 5 37 2     -mass  0.5 
element dispBeamColumn 7405 8658 8659 5 37 2     -mass  0.5 
element dispBeamColumn 7406 8659 8660 5 37 2     -mass  0.5 
element dispBeamColumn 7407 8661 8662 5 37 2     -mass  0.5 
element dispBeamColumn 7408 8662 8663 5 37 2     -mass  0.5 
element dispBeamColumn 7409 8663 8664 5 37 2     -mass  0.5 
element dispBeamColumn 7410 8649 8653 5 35 3     -mass  0.5 
element dispBeamColumn 7411 8653 8657 5 35 3     -mass  0.5 
element dispBeamColumn 7412 8657 8661 5 35 3     -mass  0.5 
element dispBeamColumn 7413 8650 8654 5 35 3     -mass  0.5 
element dispBeamColumn 7414 8654 8658 5 35 3     -mass  0.5 
element dispBeamColumn 7415 8658 8662 5 35 3     -mass  0.5 
element dispBeamColumn 7416 8651 8655 5 35 3     -mass  0.5 
element dispBeamColumn 7417 8655 8659 5 35 3     -mass  0.5 
element dispBeamColumn 7418 8659 8663 5 35 3     -mass  0.5 
element dispBeamColumn 7419 8652 8656 5 39 3     -mass  0.5 
element dispBeamColumn 7420 8656 8660 5 39 3     -mass  0.5 
element dispBeamColumn 7421 8660 8664 5 39 3     -mass  0.5 

# 四层梁 (原 Nodes 7885-7900 -> 新 Nodes 8665-8680) (原 Ele 6574-6597 -> 新 Ele 7422-7445)
element dispBeamColumn 7422 8665 8666 5 37 2     -mass  0.5
element dispBeamColumn 7423 8666 8667 5 37 2     -mass  0.5
element dispBeamColumn 7424 8667 8668 5 37 2     -mass  0.5
element dispBeamColumn 7425 8669 8670 5 37 2     -mass  0.5
element dispBeamColumn 7426 8670 8671 5 37 2     -mass  0.5
element dispBeamColumn 7427 8671 8672 5 37 2     -mass  0.5
element dispBeamColumn 7428 8673 8674 5 37 2     -mass  0.5
element dispBeamColumn 7429 8674 8675 5 37 2     -mass  0.5
element dispBeamColumn 7430 8675 8676 5 37 2     -mass  0.5
element dispBeamColumn 7431 8677 8678 5 37 2     -mass  0.5
element dispBeamColumn 7432 8678 8679 5 37 2     -mass  0.5
element dispBeamColumn 7433 8679 8680 5 37 2     -mass  0.5
element dispBeamColumn 7434 8665 8669 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2，确认是否正确
element dispBeamColumn 7435 8669 8673 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2，确认是否正确
element dispBeamColumn 7436 8673 8677 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2，确认是否正确
element dispBeamColumn 7437 8666 8670 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2，确认是否正确
element dispBeamColumn 7438 8670 8674 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2，确认是否正确
element dispBeamColumn 7439 8674 8678 5 36 3     -mass  0.5
element dispBeamColumn 7440 8667 8671 5 36 3     -mass  0.5
element dispBeamColumn 7441 8671 8675 5 36 3     -mass  0.5
element dispBeamColumn 7442 8675 8679 5 36 3     -mass  0.5
element dispBeamColumn 7443 8668 8672 5 36 3     -mass  0.5
element dispBeamColumn 7444 8672 8676 5 36 3     -mass  0.5
element dispBeamColumn 7445 8676 8680 5 36 3     -mass  0.5

# 五层梁 (原 Nodes 7901-7916 -> 新 Nodes 8681-8696) (原 Ele 6598-6621 -> 新 Ele 7446-7469)
element dispBeamColumn 7446 8681 8682 5 37 2      -mass  0.5
element dispBeamColumn 7447 8682 8683 5 37 2      -mass  0.5
element dispBeamColumn 7448 8683 8684 5 37 2      -mass  0.5
element dispBeamColumn 7449 8685 8686 5 37 2     -mass  0.5
element dispBeamColumn 7450 8686 8687 5 37 2     -mass  0.5
element dispBeamColumn 7451 8687 8688 5 37 2     -mass  0.5
element dispBeamColumn 7452 8689 8690 5 37 2     -mass  0.5
element dispBeamColumn 7453 8690 8691 5 37 2     -mass  0.5
element dispBeamColumn 7454 8691 8692 5 37 2     -mass  0.5
element dispBeamColumn 7455 8693 8694 5 37 2     -mass  0.5
element dispBeamColumn 7456 8694 8695 5 37 2     -mass  0.5
element dispBeamColumn 7457 8695 8696 5 37 2     -mass  0.5
element dispBeamColumn 7458 8681 8685 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2
element dispBeamColumn 7459 8685 8689 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2
element dispBeamColumn 7460 8689 8693 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2
element dispBeamColumn 7461 8682 8686 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2
element dispBeamColumn 7462 8686 8690 5 37 2     -mass  0.5 # 注意：这里Y向梁用了geomTransf 2
element dispBeamColumn 7463 8690 8694 5 36 3     -mass  0.5
element dispBeamColumn 7464 8683 8687 5 36 3     -mass  0.5
element dispBeamColumn 7465 8687 8691 5 36 3     -mass  0.5
element dispBeamColumn 7466 8691 8695 5 36 3     -mass  0.5
element dispBeamColumn 7467 8684 8688 5 36 3     -mass  0.5
element dispBeamColumn 7468 8688 8692 5 36 3     -mass  0.5
element dispBeamColumn 7469 8692 8696 5 36 3     -mass  0.5

# 六层梁 (原 Nodes 7917-7932 -> 新 Nodes 8697-8712) (原 Ele 6622-6645 -> 新 Ele 7470-7493)
element dispBeamColumn 7470 8697 8698 5 41 2     -mass  0.5
element dispBeamColumn 7471 8698 8699 5 41 2     -mass  0.5
element dispBeamColumn 7472 8699 8700 5 41 2    -mass  0.5
element dispBeamColumn 7473 8701 8702 5 41 2    -mass  0.5
element dispBeamColumn 7474 8702 8703 5 41 2    -mass  0.5
element dispBeamColumn 7475 8703 8704 5 41 2    -mass  0.5
element dispBeamColumn 7476 8705 8706 5 41 2    -mass  0.5
element dispBeamColumn 7477 8706 8707 5 41 2    -mass  0.5
element dispBeamColumn 7478 8707 8708 5 41 2    -mass  0.5
element dispBeamColumn 7479 8709 8710 5 41 2    -mass  0.5
element dispBeamColumn 7480 8710 8711 5 41 2    -mass  0.5
element dispBeamColumn 7481 8711 8712 5 41 2    -mass  0.5
element dispBeamColumn 7482 8697 8701 5 40 3     -mass  0.5
element dispBeamColumn 7483 8701 8705 5 40 3     -mass  0.5
element dispBeamColumn 7484 8705 8709 5 40 3     -mass  0.5
element dispBeamColumn 7485 8698 8702 5 40 3     -mass  0.5
element dispBeamColumn 7486 8702 8706 5 40 3     -mass  0.5
element dispBeamColumn 7487 8706 8710 5 40 3     -mass  0.5
element dispBeamColumn 7488 8699 8703 5 40 3     -mass  0.5
element dispBeamColumn 7489 8703 8707 5 40 3     -mass  0.5
element dispBeamColumn 7490 8707 8711 5 40 3     -mass  0.5
element dispBeamColumn 7491 8700 8704 5 40 3    -mass  0.5
element dispBeamColumn 7492 8704 8708 5 40 3    -mass  0.5
element dispBeamColumn 7493 8708 8712 5 40 3    -mass  0.5

# 七层梁 (原 Nodes 7933-7948 -> 新 Nodes 8713-8728) (原 Ele 6646-6669 -> 新 Ele 7494-7517)
element dispBeamColumn 7494 8713 8714 5 41 2    -mass  0.5
element dispBeamColumn 7495 8714 8715 5 41 2    -mass  0.5
element dispBeamColumn 7496 8715 8716 5 41 2    -mass  0.5
element dispBeamColumn 7497 8717 8718 5 41 2    -mass  0.5
element dispBeamColumn 7498 8718 8719 5 41 2    -mass  0.5
element dispBeamColumn 7499 8719 8720 5 41 2    -mass  0.5
element dispBeamColumn 7500 8721 8722 5 41 2    -mass  0.5
element dispBeamColumn 7501 8722 8723 5 41 2    -mass  0.5
element dispBeamColumn 7502 8723 8724 5 41 2    -mass  0.5
element dispBeamColumn 7503 8725 8726 5 41 2    -mass  0.5
element dispBeamColumn 7504 8726 8727 5 41 2    -mass  0.5
element dispBeamColumn 7505 8727 8728 5 41 2    -mass  0.5
element dispBeamColumn 7506 8713 8717 5 40 3    -mass  0.5
element dispBeamColumn 7507 8717 8721 5 40 3    -mass  0.5
element dispBeamColumn 7508 8721 8725 5 40 3    -mass  0.5
element dispBeamColumn 7509 8714 8718 5 40 3    -mass  0.5
element dispBeamColumn 7510 8718 8722 5 40 3    -mass  0.5
element dispBeamColumn 7511 8722 8726 5 40 3    -mass  0.5
element dispBeamColumn 7512 8715 8719 5 40 3    -mass  0.5
element dispBeamColumn 7513 8719 8723 5 40 3    -mass  0.5
element dispBeamColumn 7514 8723 8727 5 40 3    -mass  0.5
element dispBeamColumn 7515 8716 8720 5 40 3    -mass  0.5
element dispBeamColumn 7516 8720 8724 5 40 3    -mass  0.5
element dispBeamColumn 7517 8724 8728 5 40 3    -mass  0.5

# 八层梁 (原 Nodes 7949-7964 -> 新 Nodes 8729-8744) (原 Ele 6670-6693 -> 新 Ele 7518-7541) - 新增
element dispBeamColumn 7518 8729 8730 5 41 2    -mass  0.5
element dispBeamColumn 7519 8730 8731 5 41 2    -mass  0.5
element dispBeamColumn 7520 8731 8732 5 41 2    -mass  0.5
element dispBeamColumn 7521 8733 8734 5 41 2    -mass  0.5
element dispBeamColumn 7522 8734 8735 5 41 2    -mass  0.5
element dispBeamColumn 7523 8735 8736 5 41 2    -mass  0.5
element dispBeamColumn 7524 8737 8738 5 41 2    -mass  0.5
element dispBeamColumn 7525 8738 8739 5 41 2    -mass  0.5
element dispBeamColumn 7526 8739 8740 5 41 2    -mass  0.5
element dispBeamColumn 7527 8741 8742 5 41 2    -mass  0.5
element dispBeamColumn 7528 8742 8743 5 41 2    -mass  0.5
element dispBeamColumn 7529 8743 8744 5 41 2    -mass  0.5
element dispBeamColumn 7530 8729 8733 5 40 3    -mass  0.5
element dispBeamColumn 7531 8733 8737 5 40 3    -mass  0.5
element dispBeamColumn 7532 8737 8741 5 40 3    -mass  0.5
element dispBeamColumn 7533 8730 8734 5 40 3    -mass  0.5
element dispBeamColumn 7534 8734 8738 5 40 3    -mass  0.5
element dispBeamColumn 7535 8738 8742 5 40 3    -mass  0.5
element dispBeamColumn 7536 8731 8735 5 40 3    -mass  0.5
element dispBeamColumn 7537 8735 8739 5 40 3    -mass  0.5
element dispBeamColumn 7538 8739 8743 5 40 3    -mass  0.5
element dispBeamColumn 7539 8732 8736 5 40 3    -mass  0.5
element dispBeamColumn 7540 8736 8740 5 40 3    -mass  0.5
element dispBeamColumn 7541 8740 8744 5 40 3    -mass  0.5

# --- 柱 (8层, 单元号继续) ---
# 一层柱 (原 Nodes 7821-7836 -> 7837-7852 => 新 Nodes 8601-8616 -> 8617-8632) (原 Ele 6694-6709 -> 新 Ele 7542-7557)
element dispBeamColumn 7542 8601 8617 5 29 1      -mass  1.3
element dispBeamColumn 7543 8602 8618 5 28 1      -mass  1.3
element dispBeamColumn 7544 8603 8619 5 28 1      -mass  1.3
element dispBeamColumn 7545 8604 8620 5 29 1      -mass  1.3
element dispBeamColumn 7546 8605 8621 5 28 1      -mass  1.3
element dispBeamColumn 7547 8606 8622 5 30 1      -mass  1.3
element dispBeamColumn 7548 8607 8623 5 30 1      -mass  1.3
element dispBeamColumn 7549 8608 8624 5 28 1      -mass  1.3
element dispBeamColumn 7550 8609 8625 5 28 1      -mass  1.3
element dispBeamColumn 7551 8610 8626 5 30 1     -mass  1.3
element dispBeamColumn 7552 8611 8627 5 30 1     -mass  1.3
element dispBeamColumn 7553 8612 8628 5 28 1     -mass  1.3
element dispBeamColumn 7554 8613 8629 5 29 1     -mass  1.3
element dispBeamColumn 7555 8614 8630 5 28 1     -mass  1.3
element dispBeamColumn 7556 8615 8631 5 28 1     -mass  1.3
element dispBeamColumn 7557 8616 8632 5 29 1     -mass  1.3

# 二层柱 (原 Nodes 7837-7852 -> 7853-7868 => 新 Nodes 8617-8632 -> 8633-8648) (原 Ele 6710-6725 -> 新 Ele 7558-7573)
element dispBeamColumn 7558 8617 8633 5 29 1     -mass  1.3
element dispBeamColumn 7559 8618 8634 5 28 1     -mass  1.3
element dispBeamColumn 7560 8619 8635 5 28 1     -mass  1.3
element dispBeamColumn 7561 8620 8636 5 29 1     -mass  1.3
element dispBeamColumn 7562 8621 8637 5 28 1     -mass  1.3
element dispBeamColumn 7563 8622 8638 5 30 1     -mass  1.3
element dispBeamColumn 7564 8623 8639 5 30 1     -mass  1.3
element dispBeamColumn 7565 8624 8640 5 28 1     -mass  1.3
element dispBeamColumn 7566 8625 8641 5 28 1     -mass  1.3
element dispBeamColumn 7567 8626 8642 5 30 1     -mass  1.3
element dispBeamColumn 7568 8627 8643 5 30 1     -mass  1.3
element dispBeamColumn 7569 8628 8644 5 28 1     -mass  1.3
element dispBeamColumn 7570 8629 8645 5 29 1     -mass  1.3
element dispBeamColumn 7571 8630 8646 5 28 1     -mass  1.3
element dispBeamColumn 7572 8631 8647 5 28 1     -mass  1.3
element dispBeamColumn 7573 8632 8648 5 29 1     -mass  1.3

# 三层柱 (原 Nodes 7853-7868 -> 7869-7884 => 新 Nodes 8633-8648 -> 8649-8664) (原 Ele 6726-6741 -> 新 Ele 7574-7589)
element dispBeamColumn 7574 8633 8649 5 31 1     -mass  1.3
element dispBeamColumn 7575 8634 8650 5 28 1     -mass  1.3
element dispBeamColumn 7576 8635 8651 5 28 1     -mass  1.3
element dispBeamColumn 7577 8636 8652 5 31 1     -mass  1.3
element dispBeamColumn 7578 8637 8653 5 28 1     -mass  1.3
element dispBeamColumn 7579 8638 8654 5 32 1     -mass  1.3
element dispBeamColumn 7580 8639 8655 5 32 1     -mass  1.3
element dispBeamColumn 7581 8640 8656 5 28 1     -mass  1.3
element dispBeamColumn 7582 8641 8657 5 28 1     -mass  1.3
element dispBeamColumn 7583 8642 8658 5 32 1     -mass  1.3
element dispBeamColumn 7584 8643 8659 5 32 1     -mass  1.3
element dispBeamColumn 7585 8644 8660 5 28 1     -mass  1.3
element dispBeamColumn 7586 8645 8661 5 31 1     -mass  1.3
element dispBeamColumn 7587 8646 8662 5 28 1     -mass  1.3
element dispBeamColumn 7588 8647 8663 5 28 1     -mass  1.3
element dispBeamColumn 7589 8648 8664 5 31 1     -mass  1.3

# 四层柱 (原 Nodes 7869-7884 -> 7885-7900 => 新 Nodes 8649-8664 -> 8665-8680) (原 Ele 6742-6757 -> 新 Ele 7590-7605)
element dispBeamColumn 7590 8649 8665 5 31 1     -mass  1.3
element dispBeamColumn 7591 8650 8666 5 28 1     -mass  1.3
element dispBeamColumn 7592 8651 8667 5 28 1     -mass  1.3
element dispBeamColumn 7593 8652 8668 5 31 1     -mass  1.3
element dispBeamColumn 7594 8653 8669 5 28 1     -mass  1.3
element dispBeamColumn 7595 8654 8670 5 32 1     -mass  1.3
element dispBeamColumn 7596 8655 8671 5 32 1     -mass  1.3
element dispBeamColumn 7597 8656 8672 5 28 1     -mass  1.3
element dispBeamColumn 7598 8657 8673 5 28 1     -mass  1.3
element dispBeamColumn 7599 8658 8674 5 32 1     -mass  1.3
element dispBeamColumn 7600 8659 8675 5 32 1     -mass  1.3
element dispBeamColumn 7601 8660 8676 5 28 1     -mass  1.3
element dispBeamColumn 7602 8661 8677 5 31 1     -mass  1.3
element dispBeamColumn 7603 8662 8678 5 28 1     -mass  1.3
element dispBeamColumn 7604 8663 8679 5 28 1     -mass  1.3
element dispBeamColumn 7605 8664 8680 5 31 1     -mass  1.3

# 五层柱 (原 Nodes 7885-7900 -> 7901-7916 => 新 Nodes 8665-8680 -> 8681-8696) (原 Ele 6758-6773 -> 新 Ele 7606-7621)
element dispBeamColumn 7606 8665 8681 5 31 1     -mass  1.3
element dispBeamColumn 7607 8666 8682 5 28 1     -mass  1.3
element dispBeamColumn 7608 8667 8683 5 28 1     -mass  1.3
element dispBeamColumn 7609 8668 8684 5 31 1     -mass  1.3
element dispBeamColumn 7610 8669 8685 5 28 1     -mass  1.3
element dispBeamColumn 7611 8670 8686 5 32 1     -mass  1.3
element dispBeamColumn 7612 8671 8687 5 32 1     -mass  1.3
element dispBeamColumn 7613 8672 8688 5 28 1     -mass  1.3
element dispBeamColumn 7614 8673 8689 5 28 1     -mass  1.3
element dispBeamColumn 7615 8674 8690 5 32 1     -mass  1.3
element dispBeamColumn 7616 8675 8691 5 32 1     -mass  1.3
element dispBeamColumn 7617 8676 8692 5 28 1     -mass  1.3
element dispBeamColumn 7618 8677 8693 5 31 1     -mass  1.3
element dispBeamColumn 7619 8678 8694 5 28 1     -mass  1.3
element dispBeamColumn 7620 8679 8695 5 28 1     -mass  1.3
element dispBeamColumn 7621 8680 8696 5 31 1     -mass  1.3

# 六层柱 (原 Nodes 7901-7916 -> 7917-7932 => 新 Nodes 8681-8696 -> 8697-8712) (原 Ele 6774-6789 -> 新 Ele 7622-7637)
element dispBeamColumn 7622 8681 8697 5 31 1      -mass  1.3
element dispBeamColumn 7623 8682 8698 5 28 1      -mass  1.3
element dispBeamColumn 7624 8683 8699 5 28 1      -mass  1.3
element dispBeamColumn 7625 8684 8700 5 29 1     -mass  1.3
element dispBeamColumn 7626 8685 8701 5 28 1     -mass  1.3
element dispBeamColumn 7627 8686 8702 5 32 1     -mass  1.3
element dispBeamColumn 7628 8687 8703 5 32 1     -mass  1.3
element dispBeamColumn 7629 8688 8704 5 28 1     -mass  1.3
element dispBeamColumn 7630 8689 8705 5 28 1     -mass  1.3
element dispBeamColumn 7631 8690 8706 5 32 1     -mass  1.3
element dispBeamColumn 7632 8691 8707 5 32 1     -mass  1.3
element dispBeamColumn 7633 8692 8708 5 28 1     -mass  1.3
element dispBeamColumn 7634 8693 8709 5 29 1     -mass  1.3
element dispBeamColumn 7635 8694 8710 5 28 1     -mass  1.3
element dispBeamColumn 7636 8695 8711 5 28 1     -mass  1.3
element dispBeamColumn 7637 8696 8712 5 29 1     -mass  1.3

# 七层柱 (原 Nodes 7917-7932 -> 7933-7948 => 新 Nodes 8697-8712 -> 8713-8728) (原 Ele 6790-6805 -> 新 Ele 7638-7653)
element dispBeamColumn 7638 8697 8713 5 31 1      -mass  1.3
element dispBeamColumn 7639 8698 8714 5 28 1      -mass  1.3
element dispBeamColumn 7640 8699 8715 5 28 1      -mass  1.3
element dispBeamColumn 7641 8700 8716 5 28 1     -mass  1.3
element dispBeamColumn 7642 8701 8717 5 28 1     -mass  1.3
element dispBeamColumn 7643 8702 8718 5 28 1     -mass  1.3
element dispBeamColumn 7644 8703 8719 5 28 1     -mass  1.3
element dispBeamColumn 7645 8704 8720 5 28 1     -mass  1.3
element dispBeamColumn 7646 8705 8721 5 28 1     -mass  1.3
element dispBeamColumn 7647 8706 8722 5 28 1     -mass  1.3
element dispBeamColumn 7648 8707 8723 5 28 1     -mass  1.3
element dispBeamColumn 7649 8708 8724 5 28 1     -mass  1.3
element dispBeamColumn 7650 8709 8725 5 31 1     -mass  1.3
element dispBeamColumn 7651 8710 8726 5 28 1     -mass  1.3
element dispBeamColumn 7652 8711 8727 5 28 1     -mass  1.3
element dispBeamColumn 7653 8712 8728 5 28 1     -mass  1.3

# 八层柱 (原 Nodes 7933-7948 -> 7949-7964 => 新 Nodes 8713-8728 -> 8729-8744) (原 Ele 6806-6821 -> 新 Ele 7654-7669) - 新增
element dispBeamColumn 7654 8713 8729 5 31 1      -mass  1.3
element dispBeamColumn 7655 8714 8730 5 28 1      -mass  1.3
element dispBeamColumn 7656 8715 8731 5 28 1      -mass  1.3
element dispBeamColumn 7657 8716 8732 5 28 1     -mass  1.3
element dispBeamColumn 7658 8717 8733 5 28 1     -mass  1.3
element dispBeamColumn 7659 8718 8734 5 28 1     -mass  1.3
element dispBeamColumn 7660 8719 8735 5 28 1     -mass  1.3
element dispBeamColumn 7661 8720 8736 5 28 1     -mass  1.3
element dispBeamColumn 7662 8721 8737 5 28 1     -mass  1.3
element dispBeamColumn 7663 8722 8738 5 28 1     -mass  1.3
element dispBeamColumn 7664 8723 8739 5 28 1     -mass  1.3
element dispBeamColumn 7665 8724 8740 5 28 1     -mass  1.3
element dispBeamColumn 7666 8725 8741 5 31 1     -mass  1.3
element dispBeamColumn 7667 8726 8742 5 28 1     -mass  1.3
element dispBeamColumn 7668 8727 8743 5 28 1     -mass  1.3
element dispBeamColumn 7669 8728 8744 5 28 1     -mass  1.3

puts "Structure_elements OK"