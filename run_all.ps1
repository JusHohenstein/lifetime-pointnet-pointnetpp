$jobs = @(
    "--model pointnet_part_seg --dataset_path shapenet_processed --log_dir pointnet_part_seg_vanilla --log_performance vanilla",
    "--model pointnet_part_seg --dataset_path shapenet_processed --log_dir pointnet_part_seg_normals --log_performance normals --normal",
    "--model pointnet_part_seg --dataset_path shapenet_processed --log_dir pointnet_part_seg_lifetime0 --log_performance lifetime0 --lifetime 0",
    "--model pointnet_part_seg --dataset_path shapenet_processed --log_dir pointnet_part_seg_lifetime1 --log_performance lifetime1 --lifetime 1",
    "--model pointnet_part_seg --dataset_path shapenet_processed --log_dir pointnet_part_seg_lifetime2 --log_performance lifetime2 --lifetime 2",
    "--model pointnet2_part_seg_msg --dataset_path shapenet_processed --log_dir msg_vanilla --log_performance msg_vanilla",
    "--model pointnet2_part_seg_msg --dataset_path shapenet_processed --log_dir msg_normals --log_performance msg_normals --normal",
    "--model pointnet2_part_seg_msg --dataset_path shapenet_processed --log_dir msg_lifetime --log_performance msg_lifetime --lifetime 1",
    "--model pointnet2_part_seg_ssg --dataset_path shapenet_processed --log_dir ssg_vanilla --log_performance ssg_vanilla",
    "--model pointnet2_part_seg_ssg --dataset_path shapenet_processed --log_dir ssg_normals --log_performance ssg_normals --normal",
    "--model pointnet2_part_seg_ssg --dataset_path shapenet_processed --log_dir ssg_lifetime --log_performance ssg_lifetime --lifetime 1"
)

foreach ($args in $jobs) {
    Write-Host "Starting: $args" -ForegroundColor Cyan
    $argList = $args -split ' '
    python train_partseg.py @argList
}
