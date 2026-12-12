using UnityEngine;

public class Player : MonoBehaviour
{
    public float speed;
    private float move;
    private float turn;
    public float turnSpeed;
    private Rigidbody rb;


    public void Start()
    {
        rb = GetComponent<Rigidbody>();
    }

    public void Update()
    {
        move = Input.GetAxis("Vertical");
        turn = Input.GetAxis("Horizontal");
    }

    public void FixedUpdate()
    {
        transform.Rotate(Vector3.up * turn * turnSpeed * Time.fixedDeltaTime);
        if (move > 0)
        {
            rb.AddForce(transform.forward * move * speed);
        }
    }

}
