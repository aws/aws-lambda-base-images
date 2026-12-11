FROM scratch
ADD x86_64/20316e82f220ace8158852c474e8b85d0bbc234c4bdf7d98ba6d121df687f4cb.tar.xz /
ADD x86_64/6d8eb75c29f323e3a36690d6e34d43544385152b96b288c257331df977992532.tar.xz /
ADD x86_64/7852bd11d2f50e400edc3ebbcc66a577d26a39be5879e51741ab978770b3f209.tar.xz /
ADD x86_64/7fd3a8d05cdee8ed906873a0a5742b263cac9526690b5361ef738d11100ba6d7.tar.xz /
ADD x86_64/9bd44a9f5861010fd70a47ea9fc649accd3437e4143889626fe2fae27ef8a7a0.tar.xz /
ADD x86_64/dd337fec0de1c570ddd9ad5c9dfecd0d9e45723e7a1584b28824242facecf28b.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
