using UnityEngine;

public class CameraFollow : MonoBehaviour
{
    public GameObject player;
    public Vector3 playerPosition;
    public Vector3 offset;

    public void Start()
    {
        if (player == null)
        {
            return;

        }
        else
        {
            playerPosition = player.transform.position;
            offset = transform.position - playerPosition;
        }
    }

    public void LateUpdate()
    {
        if (player != null)
        {
            transform.position = player.transform.position + offset;
        }
    }
}