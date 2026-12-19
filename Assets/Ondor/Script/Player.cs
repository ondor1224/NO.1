using UnityEngine;

public class Player : MonoBehaviour
{
    public float speed;
    private float move;
    private float turn;
    public float turnSpeed;
    private Rigidbody rb;
    public float hp = 100f;
    public float maxhp = 100f;
    public GameObject[] Inventory = new GameObject[2];
    public bool Boom = true;
    public int Money; 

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

        if(Input.GetKeyDown(KeyCode.Space) && Boom == true)
        {
            Boom = false;
            Debug.Log("Boom!");
        }
        else
        {
            return;
        }
    }

}
